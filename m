Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CC7606A691
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KJdeZLRS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AHH0iGC+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VGfw8pHh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Ghpjo6rM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wyf3x9WxpDh3VwR4cGzrcl2PANBiyH7hjwH1Kt+h1+U=; b=KJdeZLRSxg6CzcVvPnWPne1jWX
	kjr5MCUTI0G5XPXDIERmVhytXHxOBQMlQJiyk01SPE8pAm5dX94R0G5xVeJlLTZCHt4jtJ2nDZ2B7
	tCmLuM/v3jY6TbZcG0FYAV5jtMrbCSfh5Z4ADD5R3Q96m39aLN5jdDK2+lktN3ILDomw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbidV-000000008Rc-2hLq;
	Thu, 10 Dec 2026 18:12:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbidU-000000008RL-0HV9
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 18:12:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xxrhfEoOW6RWm1rRmwo2Yrto/OvZhqPaoD5Pn8vf6yw=; b=AHH0iGC+wXZVPio+yrdwL1ag3G
 87WC50GSWwAqXGHfNklxtN3HpC0l/KT1utSdZp5/nFddc5TdpvtPxv+SvYLuSbtP/+FIJ9D5w/RyK
 PLEv/m4mepw82JluSZtGil4WpMF9se+Yj0tnBgg5Y0JgXa+U28j3ydM5Ky8JW50qCG7Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xxrhfEoOW6RWm1rRmwo2Yrto/OvZhqPaoD5Pn8vf6yw=; b=VGfw8pHhcJkrKbYBTqNe/RMUVf
 mp84QyXsNtulrajy0TDqXUeW6leDDm2YfOHzl/DDMACOb01A2qzWzmhIAWSs4sIjR8Fuoxr8rDz6J
 SjB8DKAqg3kzmqronZoevEItjFurDsFW9ymEnz+Gs/L1A5TmnIqWQeiFqD4QlhplKHTs=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbidT-0000000017o-1ru9 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 18:12:55 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so41426f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 10:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796926369; x=1797531169; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xxrhfEoOW6RWm1rRmwo2Yrto/OvZhqPaoD5Pn8vf6yw=;
 b=Ghpjo6rM+pGS1S5hg2e4Am6GC8t/i+2CyiC8r6OTOx/gKT2bQRtYlYnZeZk3dD6RhX
 PqHWqEDO/F4Z7JD9li4GFAxLdbMy6zV1JJ/dbbUT2ii2pe2MEx0qS0CAEUtdGiib+wAd
 TMdjX4JGZEI0wI0s57sbz63yD0cgvacGKpM7x/kcQBYMy5McuudjpyM32uqA26w5dfA0
 eHtABwiSng3aJxLk+e6DsvljP0kBG9afBrG09oXgUgnAJCHUgC4dStyEL276CjiYbCsO
 8x2kVpvEV1L/+e4gv03raSDRNOtb3aDYafZJBxIWsD7aTjLPKm5Pw5CBYVTg0YPZmEGV
 5eHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926369; x=1797531169;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xxrhfEoOW6RWm1rRmwo2Yrto/OvZhqPaoD5Pn8vf6yw=;
 b=E5vEZbAoY3vSd2aB1QPjE+QJfqrljZpofOgTZh4IshqbSYF5NTmpObAitnwj6yFAkw
 DOW3ncEW5t5Rouyorj5wXOg8w5ezsLcU/cslKXbqFrz5dvPS+7Ywr1mn+J/nUE0ph+YR
 wh4Dak6kc1L/gBd1b4yG69Bj341DJOXf4wO7WxT+b3Z3feRCSDRgvSpOIi7CL+yFdot+
 974TybCOmVzufoQ+jOB/riQnflphfNoZWSjTsULIcCmGxPiOtqUeqVD/4xRdByIHiSMn
 TbwRIxFz91UCQ6elPebeblc39Zn4NNJ48qhinL3+F8RxK9NRB0If5ldH72Tow2m67AZw
 0o9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH0ODpjYOD3qI8+v5SKuEKXOhVOSDUQwgDZTXgb61kBg25qWmqaZfrNqp9ST5oYU8D3po9+xVpQZmw0Vb8I@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9SNhWekluFkOyDKzCwOl122WvbwZfEDMm1VETGtFrYZSqbA5D+
 /3y4DljQcuvYgwq6MNhgb4u0lFtWgdJf1H19gSOQeEloS60SinzQ5PPSN6j9M7WPGxoYep/n7Qr
 1peMtGcBCDmADepZKNAhYEFXga54rNnnBgdHL6teZ5Oby7X9cG25ziXwwzXmzm7JPmTLQ
X-Gm-Gg: AZFdTZf0Cit53BNfwI3Yeo+Rp4kF+RJuitGYVZNTpzc859UdMRSgjudiWL5fxMI+AL0
 usZNdwcfD2KFWrl9R2eAS2a9C2gn7xJmYFQPO+pVq3XrqUEG3xih44Vjq89s5jRFPjrPZa3wRS1
 cxdWDm/jw781R/thw+si9tb5VnfMf04KYVZHHfSn2qrwkpZlrHEYPpFFLFUgPFAVF763Z2jBUGR
 BjzdBpGx6VC1ZP4zF9EHyGBbJRA2Oq0TUfK5lKHS8fMeGXFE6jMvse+jo6qfpSus4PGN9sdGqFQ
 jGtnnF7NjWgXpoBN+JiWVtQPrL2w3WPTDz8mMMt/6e57SB3ZTTJVyy/c0NBwga8qRGj4SE+FAkg
 xzlhmI6gFUyzTc2Ad/95qiOc81antnpcQGPJxveDn0PW9CZ9LaYnESqLNy9I/udz1X55Wj0pHaR
 yDzkuwVG3bz8u9thcSurSZWEL2XeemsU+ux87fnRMAfThk36D/Yc3uF+saFvCj+Ps+RyYvEOEfy
 XQNRFOsE+SSbzDNOCf+1qaGyddc3EkItzpGU+zhs9uu1gjSGtMqM17S/UFd9rZzZesaqZ2dD15h
 4affrARPNmBGtoJPyWRR6OXXWXMbg0dtl/uG7tmVs6fulhB4scByv3etgzFP8dcT/93uBriqtGJ
 Bp+g4k6kpHRCiKGKCXn+epaWSp0B08y1jTcfOJpOmSXZgtjcrsxSSw9GghGu7V8N/4/hLCFb3rR
 EjyJhcj7t9kS4IC84=
X-Received: by 2002:a05:600c:c096:b0:4b6:5dac:b61e with SMTP id
 5b1f17b1804b1-4bc27b510b9mr1979095e9.32.1796926368598; 
 Thu, 10 Dec 2026 10:12:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27f4a984sm1350145e9.14.2026.12.10.10.12.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:12:48 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 18:12:46 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I21d782780b7f89b3061dd97500589a24415afc23
X-Gerrit-Change-Number: 1704
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1704?usp=email>
X-Gerrit-Commit: 2aac1148066520e3b2598d7e6f4bebd686abdb09
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 18:12:46 +0000
In-Reply-To: <gerrit.1779882108000.I21d782780b7f89b3061dd97500589a24415afc23@gerrit.openvpn.net>
References: <gerrit.1779882108000.I21d782780b7f89b3061dd97500589a24415afc23@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzc5ODgyMTA4MDAwLkkyMWQ3ODI3ODBiN2Y4OWIzMDYxZGQ5NzUwMDU4OWEyNDQxNWFmYzIzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ae279c51243b4f469373df04260fdc7f5dea3e30-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbidT-0000000017o-1ru9
Subject: [Openvpn-devel] [M] Change in openvpn[master]: route: Don't delete
 pre-existing host route to VPN server on disconnect
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, charlie.vigue@openvpn.com,
 lstipakov@gmail.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7383308642804790826=="
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7383308642804790826==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Uu91QHJkwbA="; charset=UTF-8

--Uu91QHJkwbA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, chugly=2E=


R=C4=83zvan Cojocaru has posted comments on this change by Lev Stipakov=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?usp=3Demail )

Change=
 subject: route: Don't delete pre-existing host route to VPN server on disc=
onnect
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Pat=
ch Set 2: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1704?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I21d782780b7f89b3061dd97500589a24415afc23
Gerrit-Change-Number: 1704
=
Gerrit-PatchSet: 2
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerri=
t-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: chugly <charlie=
=2Evigue@openvpn=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerr=
it-Attention: chugly <charlie=2Evigue@openvpn=2Ecom>
Gerrit-Attention: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Thu, 10 Dec 2026=
 18:12:46 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--Uu91QHJkwbA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, chugly=2E </p>
<p>R=C4=83=
zvan Cojocaru has posted comments on this change by Lev Stipakov=2E</p><p>P=
atch set 2:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1704?usp=
=3Demail">change 1704</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1704?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I21d782780b7f89b3061dd97500589a24415afc23 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 1704 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: chugly &lt;charlie=2Evigue@openvpn=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipak=
ov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: chugly &lt;charlie=2Evigue@openvpn=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10=
 Dec 2026 18:12:46 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComm=
ents: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>
=

</body></html>
--Uu91QHJkwbA=--


--===============7383308642804790826==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7383308642804790826==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7383308642804790826==--

