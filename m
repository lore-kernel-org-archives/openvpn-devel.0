Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30143606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZATD6yKD;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FwMFn6tf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V7KdOCbc;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aStDptnR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=upAFTBlNrd9vl+tly5GVhW9//0AgMwXVeS3yH54NFjs=; b=ZATD6yKDZT6W+SN2eAHNzdg1Hn
	hUj7SlgvGn9a7Dm57K/8jlQfpecjq/e1vaiZbqZe+jKDAxET7NYXJMgH/nuccbIu71L3XAJ9YAfO3
	xvvhcszJQV7ky52OhPgJGh/S6ZUBMqb6yERLTce9saZacVoG5wKIAKzgfMA6ZcPnu6N0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfFKH-000000007pm-04Zk;
	Sun, 20 Dec 2026 11:43:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfFKF-000000007pe-2fC0
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 11:43:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5rauBqcYt1GsrtmETby1lHXgGfcDmqQyVsuw5sID5t4=; b=FwMFn6tfiOcYzRwMl/llv87j60
 YD/op59Mi48cktCshkmXOIAwt0REYkj+PrRn3fKotHsv0c3eK9h1vZywhVjSTVYI0K3s6reEl4xPr
 4hYh+9JUyjHCg89tu6pEdi0ZJGWKCITyrH8Ya5J85+OrxgHWxHlWJpe0bFuE5id6YI9A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5rauBqcYt1GsrtmETby1lHXgGfcDmqQyVsuw5sID5t4=; b=V7KdOCbcywrawWubbu6HFvkkpq
 DkLvA8Uh4CsT01snnmWfx4q3c6u3NDM73RQ2TZkpj1yTbqjWQY0BRG51D3eSWQiggl0gPnSUywFhP
 KJ49f0jJrVAkMGQdF/wIpW0QYYvbFu19jHHPszx6Czv+qMK8AXltMtOtAuM26scnPNP8=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfFKE-000000002mF-2I3I for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 11:43:39 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so28984005e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 03:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797767012; x=1798371812; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5rauBqcYt1GsrtmETby1lHXgGfcDmqQyVsuw5sID5t4=;
 b=aStDptnRgXv63dOYWVC2TiaAEJBq5TVlTBSzrLMoq08ikmARqUv41WXKg17VL/waK1
 enZcbL44EJtKAn5ot4Vm2D+6ZEe7eL1p7bqR+OQJ6W7Z/Jx6X2mVG1tCEagbxPgSvN5q
 Ih9Eiy94bcmKDPzEzqAu9M8CtzPSmrQWXEpN2iGufpvU3FeKuTiXuwCO/39bz0dHDfTg
 PSa9dp+p5HkkpmhoOZWtKKDrpd9kpEahkRjOiPkk9kxs1z9BZLZ4iSYnB6rUOnmktDaz
 yL6krTlHn/18yKbhNOM/0u9S0RPkfav42+zMELueOt8J2DLjweKMEM0LDt04aM8PcRVt
 +1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797767012; x=1798371812;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5rauBqcYt1GsrtmETby1lHXgGfcDmqQyVsuw5sID5t4=;
 b=E/MVSJofYW2nq8HE31obeJnyDhamLP6g3BuCNF06BzdB+oUGptIuHo4NSBLfsyG75y
 +qAgqbHR2FY4r9Xx4Uc5/9si6Y32Woya4DGt5jHwDHH6V+na7PQeOTcOmRzvQOXSO+lM
 3z+IPkRME9CfnA92Z1Iscua+pkCg/EuOv1B7BUmEsr9ybo3ahLupQKIjxpPoyBEBCv02
 v3cJ2rCJmd6/u8JCXR5vsW3hHOMIo/UwvOw7JXAFKdFNuS9U3ggcml5qThS1RqVB7eoO
 OXTXUUqoju1UTWjem8yjxPJw6/nv9QzA3G3v44GGIzAt2hQPzHhHu8xG3aKP2t3xNW2N
 wErA==
X-Forwarded-Encrypted: i=1;
 AL+hErFPtHKr7IQLpIBDiGH09n46ckzY22cgvjdoAdsL0x3xe19zIr0gbLGK91Ac1+pxk5iauRrFNTkXt0UwHVDH@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGK/47oQSBFsPQfjHhRjKl5B/jzjMEdyk68OI1iZ8Oq7Dd7rmnt
 KBTXcrSaQej71QZjjq5DeYpD3/Kvh7PMauYNJ0kSWEomJmLKTTP2Kf3/Cds1jssVbl3dLWfUtKA
 jcYrefdHcOE39XXo3y8zyJgQrz1Ty0X63PjQQwuhEE8VLMo+91I0+vfNnQ630mBOAv0NA
X-Gm-Gg: AZFdTZdT8X0YG/DJYg+8H0vhCx/DASwob/OiVLo8HVEJmV8yCWf52WVuGDBaeZ8XH1V
 PFuYlJNaBVmcXDZgrZTKejrY24GRC0Y5Y1pejj2ObFLJhrxyT2+BzxX7W8rPt1UBe1/BhmIoZyv
 GBBcUKvk4b/eIfabejqAtA6J29poqUO0itwDZ9T+Grru9ptFJzMF23/06Nx9b8hWaxmfuRgHBq9
 1qndHj88dC5NMhm2f1J6/xptSYcQobbNECgYydX2F0B3cgJHqhbgFqeBkWRPH0rN6YIL8+1wy/x
 9BtyPBDIxkXwY+JifhbozCTJmoPS9nRTg7FpZswQgnA3B8szqip6MQZmnQInwoGexGQkv5phpD0
 s+zGx/oxjfYrcvmNdI7LyP4fK04Qe9lbJm1Iqyq/kXAJYrrxw9O9ra75ounHEtbvs+l9dCMWjbU
 ACxPL3YU1b2xUZOA2GArHrfKKLyoctg9Dt//xQZtyRYwa6znfn29iWvPHj6o5J492UiY+1G5F/g
 xsIfhWW4G/EGKg3EIH4kkjRqG0+/ZINKphDm0HPtAohRhKGjgSPQvGa/emQmfDolpLgvQs3DRxA
 uwZqcugzSjw+7XA5SYTJnQYZ1m+m0wrmeW5c1jHdseLuebIF3ZSOI9rDixd8/3SUAWNojKRg1VD
 AOscJudKvMcLcFjdLdO2Z6xjXc0jC8oKYoQoCd9KeeA6uoqlo2shxXDXWzcn2QLAbCLFDwMukIw
 dIE700eIp5B4q6tadmtf/6QfnJsembcWDiR4R3Hg==
X-Received: by 2002:a05:600c:3e83:b0:4bd:8a16:c794 with SMTP id
 5b1f17b1804b1-4bdb256b2d3mr66719635e9.11.1797767011430; 
 Sun, 20 Dec 2026 03:43:31 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46e4c64sm86053295e9.3.2026.12.20.03.43.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 03:43:30 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 11:43:30 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: d9eb7165a775aa7ce7eeb8e3ee6e2d229ce82d75
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 11:43:30 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d07907ca0620eab8d963115801820c56ee92d0ff-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfFKE-000000002mF-2I3I
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6045803984453100187=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6045803984453100187==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UIFzLmETc+0="; charset=UTF-8

--UIFzLmETc+0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change subject: env_set: C=
lear the temporary copies of an env value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: -Build-Request Code-Review-1

(1=
 comment)

File src/openvpn/env_set=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2449/comment/afb9b875_c47a850c?usp=3Demail :
PS1, Line 382:      =
   secure_memzero((char *)val_tmp, strlen(val_tmp));
it seems a bit weird t=
o declare the pointers as `const` first, and then cast away the const when =
clearing=2E  I think we should remove the `const` from the declarations of =
str and val_tmp then, and the casts from here=2E



-- 
To view, visit http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail
To unsubscribe, or =
for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
G=
errit-Change-Number: 2449
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hans=
aemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem Wi <hansaemw=
@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
G=
errit-Comment-Date: Sun, 20 Dec 2026 11:43:30 +0000
Gerrit-HasComments: Yes=

Gerrit-Has-Labels: Yes

--UIFzLmETc+0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span><span style=3D"border-ra=
dius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-co=
lor: #ddd;">-Build-Request</span></p><p><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2449?usp=3Demail">View Change</a></p><p>1 comment:</p><u=
l style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: =
0;"><p>File src/openvpn/env_set=2Ec:</p><ul style=3D"list-style: none; padd=
ing: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-b=
ottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449/com=
ment/afb9b875_c47a850c?usp=3Demail">Patch Set #1, Line 382:</a> <code style=
=3D"font-family:monospace,monospace">        secure_memzero((char *)val_tmp=
, strlen(val_tmp));</code></p><p class=3D"blocks" style=3D"white-space: pre=
-wrap; word-wrap: break-word;">it seems a bit weird to declare the pointers=
 as `const` first, and then cast away the const when clearing=2E  I think w=
e should remove the `const` from the declarations of str and val_tmp then, =
and the casts from here=2E</p></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">change 244=
9</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie=
f6cb27f745adf127847bc1966732b702ba267e3 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2449 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;ha=
nsaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
omment-Date: Sun, 20 Dec 2026 11:43:30 +0000 </div>
<div style=3D"display:n=
one"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Ha=
s-Labels: Yes </div>

</body></html>
--UIFzLmETc+0=--


--===============6045803984453100187==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6045803984453100187==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6045803984453100187==--

