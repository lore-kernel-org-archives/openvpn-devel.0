Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C0C606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jufSC++u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Y5ANyPnq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=C9UXvTaZ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YdhTuvxt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7uHHQpZapwiLnFISh1QD5EkanaGY0kL7m0USoYbGRJE=; b=jufSC++ucLWNOudB7VjWTI+9M/
	yxS5BUONuDTMdROkztSDBLm1FtYOhnmyNSs2Hy+MjUK6YRf2nmnykVG0vWsA4+dYGLvcuom85XfOD
	Syr9Eek/vTp3RPvB4C8hS/QGoLK0pvszRrDu1rS/jGvfvTGriCblZcaNRjSwCox27fxg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiz8V-000000002um-198V;
	Wed, 30 Dec 2026 19:14:59 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiz8T-000000002ug-2FIl
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 19:14:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TqEjfSeEyZv7kYmmlOvlEpTWFaICEWn+ygTxXLK59xE=; b=Y5ANyPnqyyXJlXqUFaONuUefMc
 +Pya45An3sjUTCRtk4iqN02Fobrf4PYN2jEALQTlw9ZIV69yI5uSpKXILHCoaaLveGNLWf0GrtnsO
 5A5nNMYfAx7WUJBDSCBrRoxdU8cNmFSa9g5vL8vfoVglXknX6qxkjeLLTtTl1QOcG2d0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TqEjfSeEyZv7kYmmlOvlEpTWFaICEWn+ygTxXLK59xE=; b=C9UXvTaZgmUkxqkrC+fbJoa6oQ
 FN6KHUn4WC6LABfO23y75mDPBkMDnUEBrJ6/tFDJzQptacrSTxngG4xzaeQr/44uGtmXQH1zRV1lE
 4PIPg5Q9zAKJmXihxnN/eTIWVgYmA8y9qD5DjdoJOSAYvJRTDLTbF745wKP22p0wEG3g=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiz8S-000000000G8-3wBi for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 19:14:57 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so61174785e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 11:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798658090; x=1799262890; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TqEjfSeEyZv7kYmmlOvlEpTWFaICEWn+ygTxXLK59xE=;
 b=YdhTuvxtzEgweqFT7DxoBAYlrKk4IjlXKuovmOGcpctK5hxINfkarsUx83I2pG9D9n
 hD/EzdmeVPtn5s54xMQLLjCj3ZoFYBVO4btbCoJdhygIiTTqxi1IOItDkqHq9SSCPXm6
 6if16zOWmiMqPwr2BOfIlU50Qi2J9QQMZdRdFlNtpbn4/YpC4X/aDfcCN3J3VbdqLCc2
 6RIY5uq5SVHx5kP8tDBA0N3T5Se63Pk5z5E0XYQU5iQ02KVboQGAwiHT1cZRWTTxxrQb
 rR1rZNo4dRtnmitIa+T5bemiDFdFudTdIDPdkmDBnEUDDKw0pEf4r6CnL/n36XaebIPW
 bNeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798658090; x=1799262890;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TqEjfSeEyZv7kYmmlOvlEpTWFaICEWn+ygTxXLK59xE=;
 b=H2RV/1jDn132hrnnr62as4SiTRp2dz0ixlWZq0NJgO6NETgK7+D2hK6zU3PjKfRl1+
 IoNcZhiMiyUQme3sODo2dLpzCvNc5SxmZDXOBDMi5gPQdKcXOqXcXrAFZVj8zIQTGW4V
 ivgOGqoItP+1/KBf7hwkd5G8F9aDz4oHeei9eWSW6zsDbTxv79gCziuY8quhBWXHzDgY
 u+ejUrqIwesCj07pH6NHb0tHPSSA4M4WfPeOQiM7GcCHriZx+DuT6TSCXHBN6XVWRxt6
 CipO5R+XUrrxxat5AI4onN5jdVCXSVlfpYupvQc52O8ZsFZENYCyCMTklv7a5P3oaeLi
 IzlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGX221yua2Jg60Q8OncM6y7zS/5WK7EfHwegiovvWCweT46D9SGmkfg401Mc63KnAGbZhkDHXp7ya/jz/ji@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF+eAHQ+fMwwrCkV5WN/SNEyWfdBNYvdKwd86LdfYULIJyk9ZwE
 oM0fRABUAj/1TKZdIs1q40M3zxtTQn7VMKRCgIkDDiAUa+w3au5S7zzLL5jrfXTg1mnXEISWfhK
 CKkNoQ9mLmFAIR2p97Tp65VLR3Fho4pAHMU4CzcUdqvIukcjgQ2VOLir7f1VnfLEDKqju
X-Gm-Gg: AZFdTZeiwVe7/yEnEwc6w/BKrTp0qHSqFmLqJfB0HEMjUDtKXgnUEi1Mf+dXraObLBl
 ThxZYdAIADns9e6Qvx2SPvw5LY7fA8Tq1OjMJWY00v6aA9gzXgotVW46KwmIFqjxae7EkH9dLPJ
 jNvPZNNCLVhXRu26ioq4ogS0WgnuVtXtLkbMrqDg73MDlGyn2QyGZvTYK4dx628oRL2Pb/RRZ0n
 Gvx86YMSSH1C2dW85Jan6fn8cAcxTuHtDfNYhYMLBXmbx7hBKzz7PNcup1gq1WXlT/H8fCUTVuE
 wvVc75dIak5JoUXSdTQNIoPEFJMBAWnQ9KflOC4Owsqet8fvbf4uzFb24wy+9Qc/H2YQMv+TcXb
 sVumMcRxD8KYLf0e1zOMFWTvKXAbZnrAmSZPC2OD1WkNbdpzVVpw6RsGAWPjkt6F9Bqv5dGArlX
 l3x+pmdHA4HAMir9PWPPh8q9yXNa3hLqsIIXApUsIq/JrvL8TYnAFQyCEov32GsHswVG1uY1x/l
 ot5guCWSFfwwYNWEVbP10AATlWynmQENgqMptCKmknjzCXnuF/75L6hRhisd+XYLrWjaBYZPYnh
 8orTeQW3bsq09lpVT2glxsbrIBXPrKOHBFhCiQH3JZuICQmDEy1Y6J/NZaVF494aG9MfADwE6ef
 yBcAMFLvTEPwX3DpD0EEsLzUMDpKoxr+3uaD4npkN0YByhHuwNXCYNfv1ulLAlLjwlk8U3qhNzj
 ycJiAn6LrdssAIUGY2DSFX/Lgo4FPOnsnCDnb5AQ==
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bdcf8bd559mr459240785e9.6.1798658090293; 
 Wed, 30 Dec 2026 11:14:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm492154495e9.9.2026.12.30.11.14.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 11:14:50 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 19:14:49 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: 3b1090a9565f8d60d390d0c3cc20e62d01c19d93
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 19:14:49 +0000
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ce0a80ba4b5eab50f75693343d983c1eee987bba-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiz8S-000000000G8-3wBi
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tls-crypt-v2:
 default to force-cookie
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6360622398384674859=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6360622398384674859==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MYiCvIINars="; charset=UTF-8

--MYiCvIINars=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Steffan Karger=2E

Arne Schwabe has p=
osted comments on this change by Steffan Karger=2E ( https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2511?usp=3Demail )

Change subject: tls-crypt-v2: defa=
ult to force-cookie
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E


Patch Set 2: Code-Review+2


-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2511?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
Gerrit-Change-N=
umber: 2511
Gerrit-PatchSet: 2
Gerrit-Owner: Steffan Karger <steffan@karger=
=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Re=
viewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-dev=
el <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Steffan Karg=
er <steffan@karger=2Eme>
Gerrit-Comment-Date: Wed, 30 Dec 2026 19:14:49 +00=
00
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--MYiCvIINars=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Steffan Karger=2E </p>
<p>Arne Schwabe has posted com=
ments on this change by Steffan Karger=2E</p><p>Patch set 2:<span style=3D"=
border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;back=
ground-color: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">View Change</a></p><ul sty=
le=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">change 2511</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iaecddaa5=
e7a16e3058f77d8d9417c2caae468168 </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2511 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2=
 </div>
<div style=3D"display:none"> Gerrit-Owner: Steffan Karger &lt;steff=
an@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Wed, 30 Dec 2026 19:14:49 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--MYiCvIINars=--


--===============6360622398384674859==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6360622398384674859==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6360622398384674859==--

