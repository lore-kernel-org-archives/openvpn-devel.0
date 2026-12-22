Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E0F606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lg2IIU1Y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hutUtpG3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E6EAxhUT;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IlnHKIEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MAboEgMlpyvVHQeZ58/D7/gM8BFLaP1COYzGeicbAvw=; b=lg2IIU1YW/shtFXdSuVyG9XiNK
	t2Cbj3Z7rv6EWgiHMpB7tg2WtJMwc8xM3vdiYp5NJ9hrW1+F7u5vZ6GoX0T2s7k7UjF+BcqEOx1iS
	NZ9JUchOu8znAp9aTiiZmeKY/fQ3Aie5SsQBz7WnWu/5DR7vPcjGE7zIG7TxQFWAvfC4=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfzZM-000000004n3-1iv4;
	Tue, 22 Dec 2026 13:06:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfzZE-000000004ms-3rcq
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 13:06:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=i7Bfr1/gYltSxvy0nUS8FKTTbxeBuX/EYYfgbPNHohk=; b=hutUtpG39Sp6QW9JP1XDQa9elx
 KfbXJLGb1oh2d7jSxkxPTR6o+yE8Ew3Sz/XysHzR0l3wocVUWn+jWB02QGRtQd48ajtcBvJs3Z5Jo
 tr0IxLCO6Edk9RnCHXpqvutQ3eKm0L2fdUkU6/g1EQHr7M48C2w7sWS9O9NZXcxiJrSs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=i7Bfr1/gYltSxvy0nUS8FKTTbxeBuX/EYYfgbPNHohk=; b=E6EAxhUTQI/i2PANEv5wpzIkCk
 INnmjSH0D+bN1VIg8Xhqd84+W82INWPPJ+kkFTlR+qf/e2qE4lfYnSoWLouWb4UohFvRmYrCkBBEt
 3gv8huIy3FORBSAWHvx3RB7SceejJ7brvo32/28r1wgLppzze4Gjwngp18yS4a8sfWF8=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfzZD-000000002KZ-0epk for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 13:06:12 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so7998205e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 05:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797944764; x=1798549564; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=i7Bfr1/gYltSxvy0nUS8FKTTbxeBuX/EYYfgbPNHohk=;
 b=IlnHKIEafqR0t5d8aJVjrYz8R1mhn2N9xNm6LuxNDCy2gbTW+DZWmFmPereOUA4IcJ
 jWcBO45EhMUBaDzOZ1W75ua0Wk69zdpfmfARh7u/mCXMupviNdp9MBb1rM0RbOscNagq
 nfU/8aBtu6zcLhRY68LxwhYHEuZwXMB419I7dxwnfLvS7enMG2iTBXmES6N13a5l+VYg
 eLLZEY5Z3EmCcJi+90Jf4zlG6y9TOnQtNUP3X+qrEtNTFjepGGR/rU4YmLficlZ0oSud
 40m+HWs8nCmPQCWBrspQT7V+dZkprQ+wCzacoio8o0uVhSe2f2V5BRfrsLRSKLc4hz1M
 t8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797944764; x=1798549564;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=i7Bfr1/gYltSxvy0nUS8FKTTbxeBuX/EYYfgbPNHohk=;
 b=Wogn9RlYoxnAdi+rfkBT6UqPZzBkXiDW5Il/n8mQRYJduPaaOJFK6JxeSg43GmRHra
 bnTsOVPStiOr89w5e1BEgJVOd0FcnlVxJjhao5NVwo2DmebeXq6Jy2d6VUGTPj06kN6K
 TbbjSH7g3hhYhIXaoDeBVhR2OMsP9PUDhK3z/BTQ9Vmhp8yKQCX9UJpRrull629LBWeF
 3IAjbCceEy5/dFB+3qq1ZfwkKpVB0hlfuCXkBZf4ski4BJGjNTQjnzphVk4frUWiQNHK
 DMoSH8NvWKw/tMurzufK52aJTHegVUaqTdyciR4XJI5RqFt+apIgr9JvBWJEgMGQdZG5
 cyxw==
X-Forwarded-Encrypted: i=1;
 AL+hErH0bwoWQRgIReND6YKbPIU+jKmCGwSdPZqYm4h0fw5BHWcnOpfs/3JlLa9SuCRekIltkEJ0VVHjxXUKSfXm@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFRuxEtOfzVk8P0Dw1XcPX+FJ2mzBrdVrS3sf0IhXiN53xSW6UJ
 XN+2b9IcrFktXUBORHvIFN2QLHkdiKvb9T/SkatTDZTcqnUu85jXz4pdB3DhQnXBNJgMWEMqW6Y
 LD73s00Ls3/cr8apK/Y/sIYo7lsDNVBG8Sr3QUyF8YlUAvmiksEsHg0IGoI63iSjO5si3I3cXi3
 etrOk9qA==
X-Gm-Gg: AZFdTZcvJzAz2K7E8xw+KNvjuyFXMi3OGXmzfh+i9oJzRxW+HL3veWauzB49uIy1EAU
 /hxiF6OLYbHi7L8QffxraCfd5bz+MtDPbvdo4awYAlw8F042uE21Wcd1wlOEouIJgV81vG7jbeW
 6QfZ2Dxcd4pqeoiAbAYrHqeWJBwiiyOl2nziLmaa8lf2+awkEtlO03NqKH1q7j8vSJyAbL8WOX5
 1A7uO1kbWlcG9iHyv8zfomZxErBkacT6E/VEvynbIlHobMSC40OG1tiaN3Aa6cZP1AXiL1IIi2O
 DRY6RUy3gV0iXx2THRV/sk5xun23W5Eqi/sCK6iZIiKU/HDXuGNTomJHcvAFzAF7ji1thuR8HgH
 jXZbW6EvrRNt2VBQLsa0lGPMT5Za0ATd6+TVET10101q/tu/TiIGz7wkMIKMypOYajxUZ4pqXGJ
 6xPEon4Xe3zGmN/5+vBm2TP6K99A6wpWIyRSvSUOBc10HgIPJ784n7ZzTTdfNTiS30Lud49Dtt3
 zxCQ+eiGg7QMfu7pYaizFWlFV/DqCsbC1GghScmYlaHgbBTuPLiMN6yLgBEaDvS5gWWM7q+P7oc
 42z64rxLYEFATR27OsjgZIgOltFQ07EN9l5oJf5FTT9CNe0RpxIUTx+6oyYaHKMn5J2uNf/uTYi
 Fs/PO+NsRm8vRuT35o7YwQh9sx1qwP5xACczMG+UrwxY6TsIkKzUgbjZRevZV88LYlVM22C6Rbb
 0HKVu5pJng4cLPI5KJQvug0iQfCFEGOtw02J6RyA==
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdcf8abc58mr38521575e9.14.1797944764265; 
 Tue, 22 Dec 2026 05:06:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm215655535e9.3.2026.12.22.05.06.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:06:03 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 13:06:03 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d
X-Gerrit-Change-Number: 2461
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2461?usp=email>
X-Gerrit-Commit: 019a3b8545f66fb064b71e9119cfd65e5da4e918
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 13:06:03 +0000
In-Reply-To: <gerrit.1797888610000.Ibb8797d9d09932c39ad3126f556b187095b4a56d@gerrit.openvpn.net>
References: <gerrit.1797888610000.Ibb8797d9d09932c39ad3126f556b187095b4a56d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODg4NjEwMDAwLkliYjg3OTdkOWQwOTkzMmMzOWFkMzEyNmY1NTZiMTg3MDk1YjRhNTZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3967cdcc9287b8a74ada6f5d343a22bd629ea99f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfzZD-000000002KZ-0epk
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: remove const from
 string_mod_const() return pointer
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5094328075196082691=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5094328075196082691==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FwOOg0ezgLo="; charset=UTF-8

--FwOOg0ezgLo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Frank =
Lichtenheld has posted comments on this change by Gert Doering=2E ( https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=3Demail )

Change subject: rem=
ove const from string_mod_const() return pointer
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ibb8797d9d09932c39ad3126f55=
6b187095b4a56d
Gerrit-Change-Number: 2461
Gerrit-PatchSet: 1
Gerrit-Owner: =
Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Arne Schwabe <arne-=
openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenhel=
d=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attenti=
on: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Tue, 22 Dec=
 2026 13:06:03 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--FwOOg0ezgLo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Frank Lichtenhe=
ld has posted comments on this change by Gert Doering=2E</p><p>Patch set 1:=
<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2px; pa=
dding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461?usp=3Demail">ch=
ange 2461</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2461=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ibb8797d9d09932c39ad3126f556b187095b4a56d </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2461 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Gert Doe=
ring &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichte=
nheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-deve=
l &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Tue, 22 Dec 2026 13:06:03 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labe=
ls: Yes </div>

</body></html>
--FwOOg0ezgLo=--


--===============5094328075196082691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5094328075196082691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5094328075196082691==--

