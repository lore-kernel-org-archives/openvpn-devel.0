Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F778606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IwFTG9Ex;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=LiEeBQxF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ey3JpW/N;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=cr75+Cap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=EbIZIfXshM7PgXwCVl08RCh/wZ5W56r5w+JwG+YsUFg=; b=IwFTG9ExeYDCqXOBn8F7tRkFdi
	Ul6GtPyiQVNabRdwM+PTezzE9KfA0zezb9ORK6hRyI2Obr2qz9zkbiTentXoX5DEfcHrGHd9VWdF1
	WSSYAJGjTny2+CxUiV283O+tVorisnI/skWUi43exmUIQjGCnuVZv67eHJi2gvYdbfdI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiy3Y-000000006n0-3UFO;
	Wed, 30 Dec 2026 18:05:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiy3W-000000006ms-44WX
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:05:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2LNkyheWoFSNwAgHHYWf6tau60sJeGoDslSv6SQrQ7E=; b=LiEeBQxFZ9LR9pisA0GMIuRmwO
 NQF1knEGs+p9PFfrBSdD2Ib2VP7Bfv445TcDRwKUxSLF67fZWSDxkrbmR6lhZ4PavIOqmKgqqO5eN
 g1CW/GYCUv35/3on4422SDy49jz+92zJEcESmDE2ZCICwNIJpVeetFk8Aft3LDy1jOvw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2LNkyheWoFSNwAgHHYWf6tau60sJeGoDslSv6SQrQ7E=; b=ey3JpW/NwB2/4VEtc9pql17Sps
 av09sXQIkG7oLp1YGUV88BbkR0t2z+C2wIe58e9+EK5PWz0Yy940/qGVM4h2OLTT2Wd7GIOBuifqD
 /plQOSa9hhHxMw1X77NQ9Soj5L/fXkfKqnVk2WYGQQUyV9LN/MrKlop0H9aQB4mKD9oY=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiy3V-000000000o4-1NVv for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:05:46 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f16f23042fso1622462f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 10:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798653939; x=1799258739; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2LNkyheWoFSNwAgHHYWf6tau60sJeGoDslSv6SQrQ7E=;
 b=cr75+Cap4JI4hS7cCooVc+oLOawIzt4/usEMklo3oWFg+aRTgFkI1trxKPraOVMXH0
 Qc/jpFt7/sSP5IA6u220Jy+6KL5XtpnOboO30nfwkU2xu943KgIsn6wCf0j0QaeNan3K
 iTlK4xksRpbL28EwHSeK6sDS3OvjLfwVPmKKKr0SbNfzADYOQQfADnOisEgyv9v3BKKW
 MYGGmetXR7SutrlneQMCk4HbM/uot6frrblX2ISEHOUgHmzTy2sPcx0CuYJcdnfZKB+d
 WFuf9hpYUDh11isN81ArAGeVVxab1G8UBWLgMfiflu4w7IbARx+IRPL9M1ClrdEEP30q
 Zmkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653939; x=1799258739;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2LNkyheWoFSNwAgHHYWf6tau60sJeGoDslSv6SQrQ7E=;
 b=Ch16u3Fe2EnfiSgHvduw/+pg7aZEkG6yfnq02t3ryUS8J765AnRx52GHwLiXgn+Y4M
 GMMZYh8KZArQALQOCAAbSSnoCMqZLpGykr3RY8wyvtKtR89eS+Jy7rtI8isEGrF5Ji0X
 8g8kLHIZTkhTXEa6KRkO2dZiyL2SnPe40ZqGALVv7VVofmqO1AGnY3/TtZdLvBQqP0vB
 itIHfcbdqDBg+6zZpq31V3B/2ncP96yaSNAGSHZa5x9Kl1lGcMkmduq0IOLzsEeTM1EI
 +YkIDD3VfPvrm0uDh4jDyjh2g613vUnM9DsK/gFbWZp1ouKYSZhTOXKw1F4fb/Jz//ge
 uAZw==
X-Gm-Message-State: AB4q+uGENcc0ZJp+0XPrTTYejBo8kzyad0V5Yuf6wyZyWYcdpoYohFRs
 2EIlc2QkoncXjhKQNz9XhwsbIhOIpZ+LiK9pGTVoCMOSN5Ea8FbE5ONCZPfzyaR3pJhxFxDRkwv
 +7iPkrpFJxQa/Wn+mrGBIpWn0G+M9rTklfurHT6HJiouXVYPLCVoTWJOpn0JJlupbmdtUdLxYA8
 akyV3uEQ==
X-Gm-Gg: AZFdTZeaW/KmZjbLcGeW8qi4+YOsOfnCqUvBCFUEszmqCdPNVCh78LD2yw0yLnLCctd
 tYEp7Elmfh3rmrxBlrJDe4+GbxCd6k47omz/nYAI10mqGgeWLUqSnMNSc1qZeTMGbuwPa8uke8k
 oZux8hROtXAanjOy2FPPLf0vIZhnDCJTeiUyXDr7nlbrYwGi2m1bVsLhjfO4pEQtNvda5SpcqcD
 JqjD2uRLTs8PECUuYdS2pG0OnkTNV0bBb0Qm7U6FHY2Ro+mXpVK1UsSura9y+JLQ2hQcCwrGLbo
 Wsr1aU24SJjSQW4hHjlJ+z/B/tGD5ZTujUZxWkj+3w0042gV6Hn9nK7hg2waVpG6uIv6b7xNYVb
 6LXbUH6SF07zjV91vGDsNQ5VvXsN5xo9wDWAi9KFicI3t71fCXBeihcILXPJHdWhs66mfLVzg4B
 OKNcZeU8AdI1HEZr2ioC6RvPQO5h/3fZ3O/FCyldDvC7orW6sTlGoAdGIRsgK4rIRnpDvMZuz1t
 zqvUdoloHT3vx27G72VK86u4MdtGGOQUaY938Z2CrJmSOiZcd6kQy6X2dZm7jmWFVE3xOif4X4V
 Pfha6K1ghWVFzXO+r/U6/u+Tk78NYGjmYlC3p5J339OiV4PjehD9uhI27EOZ6NbakqkD18vWWks
 Lk5h4IOw0xcJjxofKUuFQjFWU4sH4+yX7fifP3vKq9ZjJhfy3grwqDUcOVW0m9m35e9uW5pCuKb
 VkGjENpViso+tMSpmeFa6ddrrndI0CAeX257Mipg==
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bdcf8b1a52mr324199855e9.22.1798653938477; 
 Wed, 30 Dec 2026 10:05:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm204438805e9.14.2026.12.30.10.05.38
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:05:38 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 18:05:37 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5c229bcce9e40ee0cabbd39cacf21865cc6a6087
X-Gerrit-Change-Number: 2514
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2514?usp=email>
X-Gerrit-Commit: a6ad7ad8a08194dd17c3350da2c572b045f5b5a2
References: <gerrit.1798653934000.I5c229bcce9e40ee0cabbd39cacf21865cc6a6087@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjUzOTM0MDAwLkk1YzIyOWJjY2U5ZTQwZWUwY2FiYmQzOWNhY2YyMTg2NWNjNmE2MDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <adf03f1e3f7d0f8398999fb1cd3ae93e5ac025e4-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiy3V-000000000o4-1NVv
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: epoch:
 strengthen recommendation to follow remote sending epoch
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, openvpn-devel@lists.sourceforge.net
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6641077969118852584=="
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6641077969118852584==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="THFKdOe4uNU="; charset=UTF-8

--THFKdOe4uNU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Ralf Lici has uploaded this change for review=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn-rfc/+/2514?usp=3Demail )


Change subject: epoch: strength=
en recommendation to follow remote sending epoch
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

epoch: strengthen recommendation to f=
ollow remote sending epoch

The epoch key usage section currently states th=
at a receiver SHOULD
switch to a higher received epoch, but immediately wea=
kens this by
calling it optional=2E

Clarify that advancing the sending epo=
ch to match a higher authenticated
received epoch is the only in-band mecha=
nism a receiver has to trigger a
rotation on the remote peer (for example w=
hen an epoch approaches its
verification failure limit), and strongly encou=
rage implementations to
follow this recommendation to avoid connectivity lo=
ss in edge cases=2E

Change-Id: I5c229bcce9e40ee0cabbd39cacf21865cc6a6087
S=
igned-off-by: Ralf Lici <ralf@mandelbit=2Ecom>
---
M openvpn-wire-protocol=
=2Exml
1 file changed, 8 insertions(+), 4 deletions(-)



  git pull ssh://=
gerrit=2Eopenvpn=2Enet:29418/openvpn-rfc refs/changes/14/2514/1

diff --git=
 a/openvpn-wire-protocol=2Exml b/openvpn-wire-protocol=2Exml
index 538a192=
=2E=2E7762c9e 100644
--- a/openvpn-wire-protocol=2Exml
+++ b/openvpn-wire-p=
rotocol=2Exml
@@ -2023,10 +2023,14 @@
           supported 16 future epoch =
keys by default=2E
         </t>
         <t>
-          When receiving an =
authenticated packet with a higher epoch than the currently used one, the
-=
          receiver of this packet SHOULD also switch to the same epoch=2E T=
his allow also the receiver to
-          trigger using a new encryption ke=
y if in the future it becomes necessary=2E But this is optional
-          =
and an implementation can continue using the old send key as log as it is s=
afe=2E 
+          When receiving an authenticated packet with a higher epo=
ch than its current sending epoch, the
+          receiver of this packet S=
HOULD also advance its sending epoch towards that epoch (one epoch per pack=
et
+          sent, so that each packet stays within the future window of t=
he remote peer)=2E This is the only
+          in-band mechanism that allow=
s a receiver to trigger a key rotation on the remote peer when
+          n=
ecessary, for example when an epoch approaches its verification failure lim=
it=2E Implementations
+          are strongly encouraged to follow this rec=
ommendation, as ignoring higher received epochs
+          prevents respond=
ing to peer-initiated rotations and may result in connectivity loss in edge=

+          cases where the receiver can no longer accept packets in the re=
mote peer's current epoch=2E
         </t>
         <t>
           As addit=
ion a peer cannot regard apparent overuse of a send key by other the other =
peer as error as the

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn-rfc/+/2514?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: newchange
Gerrit-Project: openvpn-rfc
Gerrit-Branch: master
Gerrit=
-Change-Id: I5c229bcce9e40ee0cabbd39cacf21865cc6a6087
Gerrit-Change-Number:=
 2514
Gerrit-PatchSet: 1
Gerrit-Owner: Ralf Lici <ralf@mandelbit=2Ecom>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--THFKdOe4uNU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Ralf Lici has upl=
oaded this change for <strong>review</strong>=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">epoch: strengthen recommendation to follow remote sending epo=
ch<br><br>The epoch key usage section currently states that a receiver SHOU=
LD<br>switch to a higher received epoch, but immediately weakens this by<br=
>calling it optional=2E<br><br>Clarify that advancing the sending epoch to =
match a higher authenticated<br>received epoch is the only in-band mechanis=
m a receiver has to trigger a<br>rotation on the remote peer (for example w=
hen an epoch approaches its<br>verification failure limit), and strongly en=
courage implementations to<br>follow this recommendation to avoid connectiv=
ity loss in edge cases=2E<br><br>Change-Id: I5c229bcce9e40ee0cabbd39cacf218=
65cc6a6087<br>Signed-off-by: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt;<br>---<=
br>M openvpn-wire-protocol=2Exml<br>1 file changed, 8 insertions(+), 4 dele=
tions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn-rfc refs/changes/14/2514/1</pre><pre style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;"><span>diff --git a/openvpn-wire-p=
rotocol=2Exml b/openvpn-wire-protocol=2Exml</span><br><span>index 538a192=
=2E=2E7762c9e 100644</span><br><span>--- a/openvpn-wire-protocol=2Exml</spa=
n><br><span>+++ b/openvpn-wire-protocol=2Exml</span><br><span>@@ -2023,10 +=
2023,14 @@</span><br><span>           supported 16 future epoch keys by def=
ault=2E</span><br><span>         &lt;/t&gt;</span><br><span>         &lt;t&=
gt;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          When rec=
eiving an authenticated packet with a higher epoch than the currently used =
one, the</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          rec=
eiver of this packet SHOULD also switch to the same epoch=2E This allow als=
o the receiver to</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
      trigger using a new encryption key if in the future it becomes necess=
ary=2E But this is optional</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-          and an implementation can continue using the old send key a=
s log as it is safe=2E </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+          When receiving an authenticated packet with a higher epoch th=
an its current sending epoch, the</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+          receiver of this packet SHOULD also advance its sen=
ding epoch towards that epoch (one epoch per packet</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+          sent, so that each packet stays=
 within the future window of the remote peer)=2E This is the only</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+          in-band mechanism t=
hat allows a receiver to trigger a key rotation on the remote peer when</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+          necessary, fo=
r example when an epoch approaches its verification failure limit=2E Implem=
entations</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
are strongly encouraged to follow this recommendation, as ignoring higher r=
eceived epochs</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
     prevents responding to peer-initiated rotations and may result in conn=
ectivity loss in edge</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+          cases where the receiver can no longer accept packets in the re=
mote peer&#39;s current epoch=2E</span><br><span>         &lt;/t&gt;</span>=
<br><span>         &lt;t&gt;</span><br><span>           As addition a peer =
cannot regard apparent overuse of a send key by other the other peer as err=
or as the</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail">change 2514</a>=2E To unsubscr=
ibe, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtyp=
e=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" i=
temtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail"/><meta item=
prop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:=
none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn-rfc </div>
<div style=3D"display:none"> Gerrit-Branch=
: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5c229bcce9e=
40ee0cabbd39cacf21865cc6a6087 </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Number: 2514 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Ralf Lici &lt;ralf@mandelbi=
t=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--THFKdOe4uNU=--


--===============6641077969118852584==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6641077969118852584==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6641077969118852584==--

