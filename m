Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5099D606A327
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YkUnMmtF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iWhEN2qw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=goCAZeei;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YJ45YJDq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tWjMo9mDmXUOw3NHsdFDGKZ7BR81MP5uVah2JruPz0k=; b=YkUnMmtFN9t2u/LuEDWT8+Nnbe
	EzCEq4pKA8kWrnEJ3qO5uxou4bA8kM0a1TNcd0u9Bd1zStPLBE3YzYPZVzRT/RoDpGkRoEf0X1wp4
	0r5WGWoDII9FQf15pawQGcnBg1/0BARnPgkJgV0HsNU2QiCR2votIN1NHXhOFnzrenNA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbc9R-000000001Lw-3tST;
	Thu, 10 Dec 2026 11:17:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbc9P-000000001Lp-1g8y
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:17:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f6v7Y4b+P1mAyyEAb4+R44k8haE7EongeAyl1SZnLNQ=; b=iWhEN2qwRL2EJkDVmpYfX2G7GS
 8hjKloOgrAjF8m0eYlpbMgfGFHHSFgqPtA8C5kpiJqla/QUfhp7JcaZEvyHWY5e8A87wVoE74mwy5
 b9WIcMqvj/7Ta8sXgi424iVZF+KTdcpRqfRkFgB7j9ocgsIkmzuusfWjgzgTr3D6yQwA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=f6v7Y4b+P1mAyyEAb4+R44k8haE7EongeAyl1SZnLNQ=; b=goCAZeeiHxXDofqyYaTUdaFQnZ
 sQ/Lsy+fZqx3Gn96kbznjVsyXtDmGw9iR1NeKbqDTTJu8yCSZGY+pWolcqfYoM0xOEH3o60j60W13
 ET/PW9yl+YKQ+bYqp3fvsPG+JULCmejKcMgA7+Mx7Itt1imUgTeq7SgGgt6em+koL7ok=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbc9L-000000004S6-2Hj4 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 11:17:27 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso4336365e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 03:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796901437; x=1797506237; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=f6v7Y4b+P1mAyyEAb4+R44k8haE7EongeAyl1SZnLNQ=;
 b=YJ45YJDqedGMMtteZjz/EVSzaffF+keSLLR2OuHMwQTiU3XkoHarC69QoTCBptQmZU
 7i3gDZy8uEmjybVe7Lin82xTtMYY2xulXShWhFMGHQE3UEm+8UTKcm0SE6/HNL5j4Cz3
 4DDsb+afWRzWBRMUhg4DUoKwgmg2hYB0keAuCuX6V9EuJ3tf42FXQ2j8T8ghDeokb5x8
 TDfl3uyCLe0YersIp8RAxF25cqBx+UWX0FAV9xB53hqAFT64cfKHXltnKqh56BqNX2Ue
 LJahcrCt8UuHn26PZatLrfOGkHwaZMtnclgNSlf0yBBiy0Fr0Y0EqYOBWMxxWuQlW7SD
 Nttg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901437; x=1797506237;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=f6v7Y4b+P1mAyyEAb4+R44k8haE7EongeAyl1SZnLNQ=;
 b=CIMWo9Nx0igPPLWyYIv3Pgi66szMnDRekrp4nJ4DOKryMuIMHtEjpsqeas7syFMevC
 tjROGTwf3omD630WWjKA0C7TmuUkl7+843Fd1c4Cl0IznALw/jWy2pEmfkA55KrB8pzo
 kd2n6EpQpod70kcpKuDq7+ycvPpCvLsTnXHpgCpB+kHDMyxmjfecjiF5UHrBYxjfqjka
 pxRxa8aLZjBNhp0wfkx+/Z3C22Kl4aPwVhiBu3b5gGOMsPiSJxUTBC6Cb1hnHMXJ3nYQ
 IcZBM8RAtcgjFexC3bf1rcBs52VAEjuuGNWvOwyQyIUFs1EBm/eb8KyT9EbRNL6q2EFG
 3jhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGBetbKObg4nlcqKIjLvEXy9Id1QKd9flmlIobr01c5eCj0eocSR/iJWZPuLJJR8XyDP/EtL+QrFmQG2Eh7@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8pzK+yrpKpSAZhMQYfKoyOeIDjJ9VpE9rYUksGi5kl68UMHxgV
 rtgo87NmjBQJacxrLCvkUXpQctKYqVrQZPi/hBWeVITCVJVglkwqptXcPtvPiOu7ueFxe8Nrs8R
 uTBXclemlO9jsXL5eInOTijJNHqJhlWiO2/JB5GyGifxZfq2A7tU+C7NHSlRppQRaAyG6
X-Gm-Gg: AZFdTZempv7WK2a4i5ejsNylyAt9pIdKVCWsND9Smm5I4AVsdkD1KO224nGauGpizcy
 vX5LC6LGtV9eiadI1P7m4/53W2N05vsv7iX5yFPedTnqh4L0wM+lJ/AQWtzcFhmYEk1HA+7NILX
 FgAQMrzA8k8KmjHjtPblFrX8/Qt4jtYsXqTwoO4nHGL+rYtzJCKITysmJHoL2iZIVmk36fFsLUl
 ivbTOv3OQzWcs5QRg2fMQ7A8IXDG+5+9Nd6/0woARboxuh+Tn3wLqsiq5HThfsMR0EelHT4XKy2
 tOkpiQY6Tl2XkUWyv9kEMNsZvYJ1ucfvFZiceTI02pXwlHeaJGvCDGte5UU+33phoa7kqsyvnus
 lwaYtSi5ec6dKZBgsoqizqN7Z1EU4vzzYOWd80Ddpk0sKK3HHGq2aLKOmr6d6FjbC/VzcBEdOia
 LN9HuNHHx0keuZ4xcAzKYDtbpxjRl7shQGq47tXYXYHWiwtguie8NYyNgiSt52d3OBbGUCD1qAm
 Yc+VrcSh48bKQ3+s8OrN3pAl0VuvaajljDOXoelbcZdwlZWzM6EUTK0lgWnTSteIAP2ZHx6lksq
 kqWoi+jnKbPI7Nog7P4pu/ln1jfIs4zSfUeuArUHvrYXFGdzNkfQ6O2hiFmGhoc11M7mAVko4ge
 cHRUntG3YhJYB9XEv1hL23eeULqYBPJX6HM+kns4mxVx94O7yI+CXO5W593krYrXnukq8kyQsmC
 MtwQ6u2q8LVwWw19s=
X-Received: by 2002:a05:600c:19c8:b0:4bb:eed1:4c49 with SMTP id
 5b1f17b1804b1-4bc0ed24c7dmr108388765e9.15.1796901436791; 
 Thu, 10 Dec 2026 03:17:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ab0a96bsm43346255e9.5.2026.12.10.03.17.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:17:16 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 11:17:14 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 11:17:14 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c93b307e6b9e4a95ca0776fab64a6ebac448f85f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbc9L-000000004S6-2Hj4
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, max@max-fillinger.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6530736362979941568=="
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,PDS_BAD_THREAD_QP_64,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6530736362979941568==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="EZYXSssIHQc="; charset=UTF-8

--EZYXSssIHQc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Max Fillinger=2E

Frank=
 Lichtenheld has posted comments on this change by Max Fillinger=2E ( https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail )

Change subject: C=
heck sscanf return values for remote-cert-ku
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review-1

(1 comment)

P=
atchset:

PS1: 
Does this address https://github=2Ecom/OpenVPN/openvpn/issu=
es/1172? Either way you should make sure that it does and that it is refere=
nced in the commmit message=2E



-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2416?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Numbe=
r: 2416
Gerrit-PatchSet: 1
Gerrit-Owner: Max Fillinger <max@max-fillinger=
=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max@max-f=
illinger=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Comment-Date: Thu, 10 Dec 2026 11:17:14 +0000
Gerrit-HasComments: Y=
es
Gerrit-Has-Labels: Yes

--EZYXSssIHQc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Max Fillinger=2E </p>
<p>Frank Lichtenh=
eld has posted comments on this change by Max Fillinger=2E</p><p>Patch set =
1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; =
padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p><a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Chan=
ge</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: n=
one; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2416?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> </p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Does this addr=
ess https://github=2Ecom/OpenVPN/openvpn/issues/1172? Either way you should=
 make sure that it does and that it is referenced in the commmit message=2E=
</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca65=
61198d29c8f53d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 24=
16 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-D=
ate: Thu, 10 Dec 2026 11:17:14 +0000 </div>
<div style=3D"display:none"> Ge=
rrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels=
: Yes </div>

</body></html>
--EZYXSssIHQc=--


--===============6530736362979941568==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6530736362979941568==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6530736362979941568==--

