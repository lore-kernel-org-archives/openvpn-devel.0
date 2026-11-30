Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5905606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Fv31mk1S;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=G8wtAktU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Y9EcaSHc;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OxxBOwLR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=gq/T05LC4CbLQN0G87h/PwsRQV/4CBGpyQV3ZNo8r8Q=; b=Fv31mk1S2PhlMSyDVPHJ6DdLwS
	rOmTpAYfYU79dnmgEg5Y3xXnuxGjtTpSjDDQghflgbeYZ5wfQ7M/N3CHZmnxo2/rlK6QkrdNkF+Kv
	FTcb6i6mh7ftdsBIjI88B2B+cCmYF52Mf3cUdrjemsXnmu1o/swqlObOOkqhPeLKsyvE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY8LU-000000007SP-0RLd;
	Mon, 30 Nov 2026 20:51:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY8LS-000000007SI-0TVz
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 20:51:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6JcknnSD1LbameRf27M3D0lug64jwTw0T4piPJ597Bk=; b=G8wtAktUVAhcNo5RaCmDritL1X
 Ss5wXCTKxVEdJmkD7eyMuX7b31y+EFCq9DBkOij989RvkV4lSVLMcUJv6JdeqOj0goVFydVpK6T4l
 2DWiYhFAFb8tntBDAiwonE3ZU4YIBzYoFIuMf/a1dYRvJl4FHaS1CDDIyC0Yd6nNo9JY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6JcknnSD1LbameRf27M3D0lug64jwTw0T4piPJ597Bk=; b=Y9EcaSHc+9+jNhoEUdYcEq6XVV
 HDm/Wz/B9+hZ2ZP9JYHizieMKHfho3kaPVAYvNeyS+0OazIt/CZuULyLYdc3twz3hLDPJj7+HnUwj
 6BZ612PB2amvBSc7Yd5KkMos7O8MeohC6dsLi2dT2ALxabHSvAP61Dj5jr/cW5QRNVyU=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY8LQ-000000002Md-22lJ for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 20:51:30 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so116557075e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 12:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796071882; x=1796676682; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6JcknnSD1LbameRf27M3D0lug64jwTw0T4piPJ597Bk=;
 b=OxxBOwLRveRk1VS04uoqrcXpWYoyhp12AvGatQVrPhDzxp7wUPU1Ua7Cj6rPbzYo/o
 NqMz5MzRiNzJasrouQDzwtO5iWxRPh0lMJxkuEG9DRDV8zEt73aoYOkPSyYdB9R+J+tL
 vnZA8/UEzXTxbT156K0OatWPAgXiPMtf5EHYgGInhVaNHGyRAz2XZ7UIR61n8/KshML/
 cRCnif+C3tWObhXxv1c6aYXatYQTnNZjQnJyUKHBbDj0BdSLDbe0JprKsn2rhOKeOnLN
 wp2G42cMawsPkbswUXFTDH3KcVJ9pvRca3PRidc3ocin0fGiZJewEqqyKy+DjkJZQes3
 FFag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796071882; x=1796676682;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6JcknnSD1LbameRf27M3D0lug64jwTw0T4piPJ597Bk=;
 b=n9orSsw/acnv5CbarZA71xiKQlpdKtYDI0dBH8QdRj06uvq7lAgswmcJ3rKUXgRLqR
 Y7PurP2oi0UQno73m5YXs8a03Vxsmu3efgHxCXr0TAEdOfjuKI7Xwm3whWdUKzcXq0cw
 Kz1GOvYam2OGxHXuA+XefYOu2RcUGaJzctud1f2DsBztnQRrOi2YgLpEwEy6LhQ9X4Yo
 8eRYyhpFLssH5E6TUDsh1y0j3OUbKp4irHao024M3TJjNp4dmrdSRXSDa36Urz3j1A3g
 iau9G21Y/Dz4hNv+L25Bc3+8Ftz+DHCY1XuJpD1JiwAhqe54ozJ4mJ9TQbeDvugvLbmK
 KpsA==
X-Gm-Message-State: APuU4Z/y9w/ayFfebngIVAncOnywhy94mPg6MPUpi1iVZ5D0xh0697rP
 CI/9xEH2fZUNfqSC5XH2QH2hl6vbJXViih0xkkILqN5WKCt1w8LFjtYAn9yXwCeSVH32taKRTnu
 v+TJaswlNwYZw1n6zEqiblIAqI1e8MbywLYIfl9aPsiQ92iuNncdMBLGjAzOBZtYGzgC/dkU4XV
 fURS2J5Q==
X-Gm-Gg: AZFdTZfJ+HhUdwEJOjoPOwZVweJkuIGVuhy5/2OO+uwz7jlc4DKqOPIVL28R0/4rfy3
 SXknovIboTdO1Xg/j6QjwPFOIxItwMb6HWG+Z5inpc8eo3a61+4UZk/CLfL4xzrX6++1PnutSZz
 CmYhuaFVTe4Ga/0ZQvistCrlb+WEQPwDtVDvDZ48C+XA/gwGOGy/SmqG+HIzpf6/inQ7mXuuEPv
 qrUAzYN+o3ntK5Nkm6oJUwvpYnQZdPeWK6MZ1bQhoj7d3+yxv4YbPLUhHgmxyZesweP+tB7YHaU
 NrtpV9pkQDajEGJi5ATfx6XCQecAbCXsz4MsjXtDSevvbCc5TxMhyE4wLgv/OzyMGbMydt0DoWD
 fsgwsxZFnimh1eMC6+Lxiazh3FyAbOFkvuhZdk2mROR1aScFV6DSZgQ2IoxFZixeXUAwhVU8R/m
 x6RCmEqvV9Fh3IcsigJhjUbImThRAmK8/G8Syu/1WExvRTuH2aKU88eh+OQg46P5f2PBwOuNlc9
 23Q4YEyF032RuHTWfJLcQtK8wUjWwD/u8w7vcLPd/Cb1THCyhbzZfZGLXE/fRTcQZrS0HvFc1/u
 eM0WAzM+UpGoPDw9hSNPNWX++35/VMQK2gEDma1ELLhXomURoWGDUVEBeuIzRbT6WSenUggyNR7
 u+UMAcy7UW3maA3hSbAqnf6EH74SnQZarzD/Itxm/6ImkLKt8bOEMDh01/J3ixr7g4F9r+wrhet
 0O0hqfEwP4XEuuDfzJaLGo8nbvwyJOCW2QltPn
X-Received: by 2002:a05:600c:800e:b0:4bb:7757:fe58 with SMTP id
 5b1f17b1804b1-4bb8881b9d7mr719054495e9.19.1796071881484; 
 Mon, 30 Nov 2026 12:51:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906cdcc1sm611101115e9.2.2026.11.30.12.51.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:51:21 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 20:51:20 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
X-Gerrit-Change-Number: 2382
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2382?usp=email>
X-Gerrit-Commit: e530205086e4926692463998f9cc2bdfc475048c
References: <gerrit.1796071877000.Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDcxODc3MDAwLklkNDRhYzU4ODFmNTcwODhhZTc1YWE0MGRjZmM3MmFiYTBkYzk0ZjRlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <32cce035e34d2427020070f28a321a3d3c6cb27a-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY8LQ-000000002Md-22lJ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: domain_helper: split
 out the letter and digit check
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
Content-Type: multipart/mixed; boundary="===============1662488069218548572=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1662488069218548572==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1BE8bqJElfc="; charset=UTF-8

--1BE8bqJElfc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2382?usp=3Demail

to review the following change=2E
=


Change subject: domain_helper: split out the letter and digit check
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

domain_helper: s=
plit out the letter and digit check

The dns updown runner needs the letter=
, digit and non-ASCII part of
the domain name check for interface names, wh=
ich allow different
punctuation=2E

Add doxygen comments to the helpers whi=
le there=2E

Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
Signed-of=
f-by: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
---
M src/openvpn/domain_he=
lper=2Eh
1 file changed, 32 insertions(+), 2 deletions(-)



  git pull ssh=
://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/82/2382/1

diff --git =
a/src/openvpn/domain_helper=2Eh b/src/openvpn/domain_helper=2Eh
index be9c1=
16=2E=2Ee4e7fc7 100644
--- a/src/openvpn/domain_helper=2Eh
+++ b/src/openvp=
n/domain_helper=2Eh
@@ -21,15 +21,45 @@
  *  51 Franklin Street, Fifth Floo=
r, Boston, MA 02110-1301 USA=2E
  */
 
+/**
+ * Check if a character is an =
ASCII letter or digit, or a non-ASCII byte
+ *
+ * @param  c        charact=
er to check
+ *
+ * @return bool to indicate if the character is one of tho=
se
+ */
 static inline bool
-is_allowed_domain_ascii(unsigned char c)
+is_a=
lnum_or_non_ascii(unsigned char c)
 {
     return (c >=3D 'A' && c <=3D 'Z'=
)
            || (c >=3D 'a' && c <=3D 'z')
            || (c >=3D '0' && c=
 <=3D '9')
-           || c =3D=3D '=2E' || c =3D=3D '-' || c =3D=3D '_' ||=
 c >=3D 0x80;
+           || c >=3D 0x80;
 }
 
+/**
+ * Check if a characte=
r is allowed in a domain name
+ *
+ * Besides letters and digits, dots, das=
hes and underscores are allowed=2E
+ * Non-ASCII bytes are accepted as well=
, so that UTF-8 encoded names pass=2E
+ *
+ * @param  c        character to=
 check
+ *
+ * @return bool to indicate if the character is allowed
+ */
+s=
tatic inline bool
+is_allowed_domain_ascii(unsigned char c)
+{
+    return =
is_alnum_or_non_ascii(c) || c =3D=3D '=2E' || c =3D=3D '-' || c =3D=3D '_';=

+}
+
+/**
+ * Check if a domain name contains only allowed characters
+ *
=
+ * @param  domain   NUL terminated domain name
+ *
+ * @return bool to ind=
icate if the domain name is valid
+ */
 static inline bool
 validate_domain=
(const char *domain)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2382?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e
Gerrit-Change-Number: 2382=

Gerrit-PatchSet: 1
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>

--1BE8bqJElfc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Heiko Hund would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">domain_helper: split out the letter and digit check<br><br>The dn=
s updown runner needs the letter, digit and non-ASCII part of<br>the domain=
 name check for interface names, which allow different<br>punctuation=2E<br=
><br>Add doxygen comments to the helpers while there=2E<br><br>Change-Id: I=
d44ac5881f57088ae75aa40dcfc72aba0dc94f4e<br>Signed-off-by: Heiko Hund &lt;h=
eiko@ist=2Eeigentlich=2Enet&gt;<br>---<br>M src/openvpn/domain_helper=2Eh<b=
r>1 file changed, 32 insertions(+), 2 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/82/238=
2/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/domain_helper=2Eh b/src/openvpn/domain=
_helper=2Eh</span><br><span>index be9c116=2E=2Ee4e7fc7 100644</span><br><sp=
an>--- a/src/openvpn/domain_helper=2Eh</span><br><span>+++ b/src/openvpn/do=
main_helper=2Eh</span><br><span>@@ -21,15 +21,45 @@</span><br><span>  *  51=
 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA=2E</span><br><span=
>  */</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check if =
a character is an ASCII letter or digit, or a non-ASCII byte</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ * @param  c        character to check</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ * @return bool to indicate if the character is o=
ne of those</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</spa=
n><br><span> static inline bool</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-is_allowed_domain_ascii(unsigned char c)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+is_alnum_or_non_ascii(unsigned char c)</span=
><br><span> {</span><br><span>     return (c &gt;=3D &#39;A&#39; &amp;&amp;=
 c &lt;=3D &#39;Z&#39;)</span><br><span>            || (c &gt;=3D &#39;a&#3=
9; &amp;&amp; c &lt;=3D &#39;z&#39;)</span><br><span>            || (c &gt;=
=3D &#39;0&#39; &amp;&amp; c &lt;=3D &#39;9&#39;)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-           || c =3D=3D &#39;=2E&#39; || c =3D=
=3D &#39;-&#39; || c =3D=3D &#39;_&#39; || c &gt;=3D 0x80;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+           || c &gt;=3D 0x80;</span>=
<br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Ch=
eck if a character is allowed in a domain name</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+ * Besides letters and digits, dots, dashes and underscores are a=
llowed=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Non-ASC=
II bytes are accepted as well, so that UTF-8 encoded names pass=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ * @param  c        character to check</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * @return bool to indicate if the charac=
ter is allowed</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+static inline bool</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+is_allowed_domain_asci=
i(unsigned char c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return is_alnum=
_or_non_ascii(c) || c =3D=3D &#39;=2E&#39; || c =3D=3D &#39;-&#39; || c =3D=
=3D &#39;_&#39;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ * Check if a domain name contains only allowed characte=
rs</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * @param  domain   NUL terminated=
 domain name</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to indic=
ate if the domain name is valid</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ */</span><br><span> static inline bool</span><br><span> valida=
te_domain(const char *domain)</span><br><span> {</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2382?usp=3Dem=
ail">change 2382</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2382?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: Id44ac5881f57088ae75aa40dcfc72aba0dc94f4e </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2382 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-de=
vel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body=
></html>
--1BE8bqJElfc=--


--===============1662488069218548572==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1662488069218548572==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1662488069218548572==--

