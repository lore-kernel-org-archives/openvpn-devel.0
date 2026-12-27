Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7086606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 10:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EEdyjYMp;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=htg9Bbvh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aY/oFV7O;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VbOR5Dtd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u2TVwJrlDOGDn3nDufCE0PEjkDmLGfyDo2lN9wjL9eE=; b=EEdyjYMpAOiJ+Q4Nui0WDZYT/+
	XbDZifYdRuGk9ssLULo169eELigEusCRM/nyBXHpARdl8wkH0oBE+6rwFr9VWBHcNikybePZTJpby
	3+q3VZRYot5gSp3yPDD/tYxikNnuOh2PsTmhMV4btFSN4VDF8Z9VV9Wd4c+EPGRoBDm0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhlbM-000000000HX-3vF5;
	Sun, 27 Dec 2026 10:35:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhlbL-000000000HN-21oo
 for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 10:35:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=z6QQ3goKDkOAHc8A1DtwXe3BlR6kRPuhT3D/En8jScE=; b=htg9BbvhFHTE3cF+EFM2jJX799
 7fdz0MY25mVMB8ZUbY9e3x14C+xdcGp/G5RD0I8WmudkM/cAEG4ggI4AGwdkElkCVH9xbGpugdkgr
 fsfzl+Ixmgc6B1EufzlWHs9RDKxXCJRHPCi7PNLhm+/6iBXTY/gHdcyQPvBCV3ipVGkc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=z6QQ3goKDkOAHc8A1DtwXe3BlR6kRPuhT3D/En8jScE=; b=aY/oFV7OItf59U6YP9+sFi3iQl
 DF0RqOBI/HBV8DDuIO2PxFJotwLMNZZ5dZbcX/DELl8ORmpfZmBrkl9lwoczd5+5dK3ASgIKgke8S
 N5JVfINTj2pmeZPSIEwTxVDr1COxJZjLfPXxpJHJh4AVsLODdh36PJcKn8RTS3wXnnSA=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhlbJ-000000001UA-0gcG for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 10:35:43 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdc22dc8efso44103205e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 02:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798367734; x=1798972534; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=z6QQ3goKDkOAHc8A1DtwXe3BlR6kRPuhT3D/En8jScE=;
 b=VbOR5DtdaSXk7U1xiogDTWddATBbcGzGlA/lXRQVYOpuX7Nw0vzRSAoaojiMRycN7M
 uqQB2lWSdQV4BMXrJty6T91V4HvmHxAlAwwxvMhM05dkRqBRXt1JBkCSYxp5WELO5kJV
 ldXzwfEetPVhcGf9mfBHoqsrCqQ8CdEfDYbS1bn1tBQL2J1IQC/MJfplrw52LDWM7K9l
 0fg7lNL+RffAvTfmvy/962mSoNopPx6rodO9XHYZNKWQV6FLw/TcO/mbEMLmX+aGDKCF
 Fjuk+qL3ASI71DLDQTBzkWrjIHVM6zH9EJ3zpTKOWRjig9dNbRcNt1zEQH7hxr8Dx50Z
 gW4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798367734; x=1798972534;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=z6QQ3goKDkOAHc8A1DtwXe3BlR6kRPuhT3D/En8jScE=;
 b=IyBe2EPGictPfJIthEbyhAE6zfjb92f6fant+42lpXoFHuk4QZtsJD7OIdUIw8zRWl
 qsLlndXHxJqo3YWKeFnNwMr9oHR4ve8BytjOxIVQMjPsQ1ePEpQtHH7zMz8Qi2IPVJt2
 BPLMBhNUM8ifQjVQ2ndyi5yFVk1Ppe2ess0eYXo9urZlqMf9aviySqvA9vnfEMGEZU3i
 I7nbfUn6qsXxk3sJZPhYt+dP20TQ6oBBBDLOrvVTmL8PxvS9Ti79dluhj5tX9ZaLkr21
 eTyl1Sa7mhO8N5iTZJrfExFo9L0495i0Bx3D1ots1VBXdXMbhhNozhQ6nF8GKXiA3L8C
 Oj1w==
X-Forwarded-Encrypted: i=1;
 AL+hErG+0EWY88o/7qVcFsGoCSElXZjuLd/N/Ih1NR+W4JYfo7R/AIFkkhLdrvDCdQLOe9I/7GRI0j7pFknaDNNi@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGG4pv+vRyn4HYuO8qgnVr83IqeBv3Y6H49TJTcgOA4oVfXkrtA
 cch7IkjIos72AwL4RECcjlMefVZr/V0/GxqSKtWy3YoYVINjOSUlXCO9E5r8FkrXETyiNduDlzP
 oZ3/YFtxIBvIBJ0iRPLlAOUCXxIhctMleMNOuFGz7uYBZkb1R4exgyLG8s8beMwDKQTyb
X-Gm-Gg: AZFdTZfqkZ6m4sg+vnV9ie7z7DvwV2UiQKq6+S1VZDHx/I5wyXUh0Xb6Yetr4aBhmkt
 PPgYC8EWUj7y6Cu1kkhfHqj9TrZ5a2chUPJvkBey7HfMMB13hv7EYqUa2O5FLYh9lFfGUOVOoTc
 +E6Z/9W/WKD+BqkrqvZoeGqabnR3egX2SACploF2Ek1RgfQnZIkE2q3EoNX8WwKdvAqY8GLZsUv
 Jdhd+TeVntvxVAlx4z28LhGf7USCUaPPiF9ENxHyfn8X5llJqYLY+MJcd16PM51im955SPAYgW1
 mFuC+IOtS7hgFtmAG768YZCGE5rakiPiLxpWMEleJ6LLXUfAxY9MyDz6xLHuwI5naS1W+iqL/KM
 ntdC+jZ+qe7BzuRaB6MxyIhcaX+8Hy1nbr84WegBRDWfCE6PKTEezW6X+5HoFUJPBnoiZsedkMq
 lpfAemCBXfAbDAqhZKhqdKPdjdj2fSL04AigGyriH/Zr7wD8LEhrUxnyl8JepvaX29iptnFXfaf
 k7ZWQp/jcl1MN4kz1irj597+VfkqEBv3mgQBfPLWcGED8m+kYEaZu0vyYzR5SPcTqynizIg3WCa
 6d9ZBbav6aD0L1WhGbSzp9BSY/vlmabUaSKNnQ0Ge7qDVgu8BQN57Yz/3PMjSoB6jyndco0FonR
 AZ9iUksG+9rXu2FEM+NfkxeJGX1tYQiNNSioh8vynNQ+3+tmiC73rTJb34uOzlubYvObb5ETcWN
 JQU7wLYxycscRmZPRA9GuoUbahSCWW5V+W/CJGhg==
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id
 5b1f17b1804b1-4bdcf8dc9b0mr286980745e9.30.1798367734402; 
 Sun, 27 Dec 2026 02:35:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm208300625e9.9.2026.12.27.02.35.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 02:35:34 -0800 (PST)
X-Google-Original-From: "Marek Zarychta (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 27 Dec 2026 10:35:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: deleteVote
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f033f103c2
X-Gerrit-Change-Number: 2474
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2474?usp=email>
X-Gerrit-Commit: 1a42ab9d9b90e32c2f658098083093577671f753
In-Reply-To: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
References: <gerrit.1798135342000.I28d8c43c6c343df6778236e7285826f033f103c2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTM1MzQyMDAwLkkyOGQ4YzQzYzZjMzQzZGY2Nzc4MjM2ZTcyODU4MjZmMDMzZjEwM2MyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5e95e76e945f7b6ddf1737bde8445d044938b773-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xhlbJ-000000001UA-0gcG
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Add --ifconfig-table
 option
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marek Zarychta \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: zarychtam@plan-b.pwste.edu.pl, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Marek Zarychta \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5055520698383646380=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5055520698383646380==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8Avfwq3COvo="; charset=UTF-8

--8Avfwq3COvo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Marek Zarychta has r=
emoved a vote from this change=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2474?usp=3Demail )


Change subject: Add --ifconfig-table option
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Removed Code-Revie=
w+2 by Marek Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: deleteVote
Gerrit-Project: openv=
pn
Gerrit-Branch: master
Gerrit-Change-Id: I28d8c43c6c343df6778236e7285826f=
033f103c2
Gerrit-Change-Number: 2474
Gerrit-PatchSet: 4
Gerrit-Owner: Marek=
 Zarychta <zarychtam@plan-b=2Epwste=2Eedu=2Epl>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: Marek Zarychta <zarychtam@plan-b=2Epwste=2Eed=
u=2Epl>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--8Avfwq3COvo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Marek Zarychta <strong>remove=
d a vote</strong> from this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2474?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap">Removed Code-Review+2 by Marek Zarychta &lt;zarychtam@=
plan-b=2Epwste=2Eedu=2Epl&gt;</div><p>To view, visit <a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail">change 2474</a>=2E To uns=
ubscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2474?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: deleteVote </div>
<div style=3D"display:none"> =
Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: =
master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I28d8c43c6c343=
df6778236e7285826f033f103c2 </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Number: 2474 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: Marek Zarychta &lt;zarychtam@=
plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Marek Zarychta &=
lt;zarychtam@plan-b=2Epwste=2Eedu=2Epl&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--8Avfwq3COvo=--


--===============5055520698383646380==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5055520698383646380==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5055520698383646380==--

