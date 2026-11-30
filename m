Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BF5606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MZAL7GGD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ym1BCexD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SpWW1WHf;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KKtRspBe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=QcKpKbX7UfKZk41uvB09ivF+uRBoPIiGKF2QwHOjmnk=; b=MZAL7GGDBHZVHOkNa/wDuTSsSC
	S+W8MFGJv4cSiBxycbuU42Atyicv6Bua/L3lE69rQR8hMapjPzBVHpmJkFq80Uza2DGZwGAesJGZG
	xNOOaHCHcakLdYPr/kx0fmLqaznBKqFo0OC14gSx8MEopLyBHYimQVzAcoXlb3/W52Gk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY8xV-000000008Q1-3OaZ;
	Mon, 30 Nov 2026 21:30:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY8xU-000000008Pu-2vI4
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:30:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CPnIRVhf4/MHke8mFybjVTy9dYNQyF3NzSEbuMUg+5s=; b=Ym1BCexDux2rt97HVVslZjMkl9
 Vqye4Ue4FtLg2aKFgR4Hx9nEh8rZah2mo5XYZQJOL62cqEq33/Y2ptgAeFRPrhxv7Ar6lG78L9ghD
 o0I0xiJzHwfUEEih1odWYsprl6AZnc/dpghoklmLUez7ignASttA5rDcn2Xsk5gL4U1c=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CPnIRVhf4/MHke8mFybjVTy9dYNQyF3NzSEbuMUg+5s=; b=SpWW1WHfq3yxxPxJXfj/JUU7Cr
 qmTOPQ+/ZocYnjnyt3SXn+yEUe09QFBLe0pE73WNWgPm6C6waueh4kKxRv9Y4rbpNNaTyi2A3wzgF
 bEMBfYIJIm6zURGKYjCmFS6zGoK625z18Wyn6tKlQgER7sL8ARFGTZSxQXh1jr8rIThM=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY8xT-000000003JL-0KMW for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:30:48 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48e47347279so6736480f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 13:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796074240; x=1796679040; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CPnIRVhf4/MHke8mFybjVTy9dYNQyF3NzSEbuMUg+5s=;
 b=KKtRspBeumULGVUojJjlBXaOmXZb01zzFyfTQ5B50SKhfDjnSRLJa+sF4mJ2V+jgaY
 oaZqgVJMBATQNUP5iAEoNf7LbbHUpyBR71jJtTFLxv/owH4LY8/gLVdhFfpRFnCqvYMp
 Afq59CitN2gV7pGdl+ooN37slT2hBpgNrLU+YSXQxtJvzj2aSkXNW02/qnMaeXbdG/Lw
 ThXbx0DYai8OQ9rifatqRgvX7jlUyF+0TTTmaZvZA1m8nJDrD2qj2Lo095cTkjILV97y
 66CJMTX6KE0NuahEhsMt1WbWgau4786Xy2uk3tn7O+icJvZUs/60YBboUoB1Cq5uEgPT
 52YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796074240; x=1796679040;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CPnIRVhf4/MHke8mFybjVTy9dYNQyF3NzSEbuMUg+5s=;
 b=YbJfe0kJyZssKmCSzXu+dU6OGj+99llQvmuaVQ9XIAzPXo4VT+SqM4comx3QDQRpNp
 dpo/lOPwM6x1ohaaa5kZRTeGPiUL1EfaJ4dQmsowdvuZ04LtI018bvkOlEx68PIlR+NV
 B3wzX5GYtUbMQLbQhgUBn6EOfbofIfZxPTypud1ggNpIQe8m0IugENBoYXE71x6+MxRi
 0citQXW/08hfJaVp8cJkBZUTK976cUO4h4YLOaAHcGRKg9X6D0D472m4uY+rrRUviYrW
 EuR6pbrEGCiepdpcGX8M61JWn+oeXYQxuWV4+49+38Fv9hSr+Dy5HQiKociCqlC6Mgb1
 M3nQ==
X-Gm-Message-State: APuU4Z+0ZSA4FbYviHK7hUpSOK3VYnSQnmNdQPim6u66c2Y0JLZcnUe4
 /PNi0+DhN2iDrQapvqbaHAAW7GIJUQUK1rNVudUitjVJeE1mMGpvJVSydJ2lByGXTE7h0NlGPuA
 gcHyHwibeTwwMug7HWosL4NzOuRNisN7rwCkjuINEw3kTq1q+HVT1+aseHYlZ4f0hsONd+Kex7p
 RFavhC+Q==
X-Gm-Gg: AZFdTZds0JGZK3bhRZvYRhbB+/Hty3hTRbZhjzVPShfvCcSgF81DABP0of2JIc7vvtd
 +LttQccOMpZ0umIKWEjoS6yptWBQ/fm5WwyMMdiKWE/K+OpcX1dLUOA7WHjHgzmE1MDuPxUBYLO
 QkzrGUkDX27nAKwBe1DXUroMNu/cdlqCE2RSYhR64qKeL49Ik27dVTCUEwSDHVLRHgExxb/RN5O
 Ezk1s4OkMTHlaLWq15HESSxgTPqku7f6Ia+kDp1oUhqT/hfwitdwLMpKUs9Gvv/g1rZu5kES/Yc
 sAr3wjfedrktsk/xSB/x59TozdH3Dzuy2euDAqiC+mP/VM4S5q9xn1RUtMUhK0nLVhSTKs79ctB
 6NNhVPj2Nf4yccmCuQW4ro28iYJYcFvLyfJdI1Twz/Tng3eonfxvkUdNrAh78qWVBf22ifRcIzH
 giEEoNuMfmZgtDiy90t8Q5HuBr+QW+ci4KuVTdiytOpR2UepLGG2A3hGF1AzI7PRlpWLlw/7eL9
 FeggRGWmGk8QlVMdacyb3agxUX93cQtdSwcBMlMv5gM7bRwpPeyylYa39Qu+uhRNR/wMy/Jp8iF
 2HmPXzSE9k/73/b8RbEImndJB/wDdu4bbf3WKy1vjr72CfYXlgKHUmvbCPRVzoPl9+jx/9KU33g
 1HX6DyT9O5YQ+CC4DXRv2n84NxTRw6+clYptgR2vBCCF10nyaL/A3hakWhsSDWRQHlzgROj1TFY
 6zhCqdCt/e1VGi6Ho=
X-Received: by 2002:a05:6000:310b:b0:4b7:6dcb:e92f with SMTP id
 ffacd0b85a97d-4b76dcbea9emr47143054f8f.21.1796074240332; 
 Mon, 30 Nov 2026 13:30:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb4341sm66179654f8f.4.2026.11.30.13.30.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:30:39 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 21:30:39 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936
X-Gerrit-Change-Number: 2384
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2384?usp=email>
X-Gerrit-Commit: 64e7184235d94881195f89b6bdc918ffacfd00b6
References: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkk0OTRmYjhmM2M5NWQyNjU0ZmM2MjM3NjMxZTFiMTI1OGIyMGEwOTM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <33c23203ee51747352c9b5e76255ec6c1a022d14-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY8xT-000000003JL-0KMW
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: crypto.h: fix
 doxygen warnings for struct key
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Heiko Hund \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: heiko@ist.eigentlich.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Heiko Hund \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7023087784699380415=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7023087784699380415==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PBcVmU80tJg="; charset=UTF-8

--PBcVmU80tJg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2384?usp=3Demail

to review the following change=2E
=


Change subject: crypto=2Eh: fix doxygen warnings for struct key
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

crypto=2Eh: fix doxyge=
n warnings for struct key

The note about the wire format was appended to t=
he @ingroup line, so
doxygen took each of its words for a group name and wa=
rned about it=2E
Move the note into its own paragraph=2E

Change-Id: I494fb=
8f3c95d2654fc6237631e1b1258b20a0936
Signed-off-by: Heiko Hund <heiko@ist=2E=
eigentlich=2Enet>
---
M src/openvpn/crypto=2Eh
1 file changed, 4 insertions=
(+), 2 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/84/2384/1

diff --git a/src/openvpn/crypto=2Eh b/src/openvpn=
/crypto=2Eh
index f0cacde=2E=2E300e9b7 100644
--- a/src/openvpn/crypto=2Eh
=
+++ b/src/openvpn/crypto=2Eh
@@ -138,8 +138,10 @@
 
 /**
  * Container for =
unidirectional cipher and HMAC %key material=2E
- * @ingroup control_proces=
sor=2E This is used as a wire format/file format
- * key, so it cannot be c=
hanged to add fields or change the length of fields
+ * @ingroup control_pr=
ocessor
+ *
+ * This is used as a wire format/file format key, so it cannot=
 be changed
+ * to add fields or change the length of fields=2E
  */
 struc=
t key
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/238=
4?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchan=
ge
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I494fb8f=
3c95d2654fc6237631e1b1258b20a0936
Gerrit-Change-Number: 2384
Gerrit-PatchSe=
t: 1
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>

--PBcVmU80tJg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Heiko Hund would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">crypto=2Eh: fix doxygen warnings for struct key<br><br>The note a=
bout the wire format was appended to the @ingroup line, so<br>doxygen took =
each of its words for a group name and warned about it=2E<br>Move the note =
into its own paragraph=2E<br><br>Change-Id: I494fb8f3c95d2654fc6237631e1b12=
58b20a0936<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt=
;<br>---<br>M src/openvpn/crypto=2Eh<br>1 file changed, 4 insertions(+), 2 =
deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/84/2384/1</pre><pre style=3D"font-family: mon=
ospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/cr=
ypto=2Eh b/src/openvpn/crypto=2Eh</span><br><span>index f0cacde=2E=2E300e9b=
7 100644</span><br><span>--- a/src/openvpn/crypto=2Eh</span><br><span>+++ b=
/src/openvpn/crypto=2Eh</span><br><span>@@ -138,8 +138,10 @@</span><br><spa=
n> </span><br><span> /**</span><br><span>  * Container for unidirectional c=
ipher and HMAC %key material=2E</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">- * @ingroup control_processor=2E This is used as a wire format/fi=
le format</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * key, so i=
t cannot be changed to add fields or change the length of fields</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+ * @ingroup control_processor<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+ * This is used as a wire format/file=
 format key, so it cannot be changed</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * to add fields or change the length of fields=2E</span><=
br><span>  */</span><br><span> struct key</span><br><span> {</span><br></pr=
e><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
384?usp=3Demail">change 2384</a>=2E To unsubscribe, or for help writing mai=
l filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Ema=
ilMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eo=
rg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2384?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Ch=
ange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newch=
ange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<di=
v style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displa=
y:none"> Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936 </div>=

<div style=3D"display:none"> Gerrit-Change-Number: 2384 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>

</body></html>
--PBcVmU80tJg=--


--===============7023087784699380415==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7023087784699380415==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7023087784699380415==--

