Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB42B606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=en+OF1ZU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=juZhoKSP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WMdME9Ah;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e6Vu8U9q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aAindauslmAU3mjdNYTy2zKhncWxbXyscgtRHWXhtM8=; b=en+OF1ZUUxrKSjRYR/LnvqYK2N
	x0kKMcaq0BS94yrnqlwfZCtrnKv+bugObzcMR8LDlk5xpyY2edczU4bRVNipaPvWM7Z005O+7CsEo
	edk+TZik8igjR3O+2fxVRE8uf5/Qe8/ausbAciMAS/Q0vLfkRIb4UPoMj0WVtmLjB5+w=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasHT-000000000Ow-1d9c;
	Tue, 08 Dec 2026 10:18:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasHS-000000000Ob-1C93
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:18:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BUL8hqSA0Nrukj+1UwFxcG2TrqzTYYXSy0NpfwtBuaI=; b=juZhoKSPXxp8jtr01/FuesGOKY
 7C1hMhHyeLWvAug2RMLRujAD7zNPjkbPmWwiwcegX8jlx/Z0WijrRiCcgAcTf7F1eC8Gp8QhvWyEp
 9LkuLQrEtctmy4rteoE/fQRu5pd+d+R7McqtkmocsGwdyJYNVkSDt8XF5xXUIDpmJjrw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=BUL8hqSA0Nrukj+1UwFxcG2TrqzTYYXSy0NpfwtBuaI=; b=WMdME9Ah2ApEdntvd1LuIW35R8
 x8bWXcCnNwpslFirtu5kyOzq/SWsZ5x8uZfJATd4YPaqAU20Xjwrd4JjNQFmSbu6kT6AEUOWlPEor
 ikpdVhfQR9vXyMGufrinfnJND9ejN6Z8J1eDnWqz3LqyKZdI4wAof8Y+UPbGlGLVDW8I=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasHQ-000000003op-2sHw for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:18:42 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so3521893f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796725114; x=1797329914; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=BUL8hqSA0Nrukj+1UwFxcG2TrqzTYYXSy0NpfwtBuaI=;
 b=e6Vu8U9qBflzwEV8xV5aPOxrUdhJpMkUnD9kGhu8VSq5FN5jwhP42IEL6DkfpBbmig
 GHZUUv0oh/JjPYb0FdS+f33a5id++qO4hj+dwDkVn4wDrYQPWnblxd42eSbeDLcBqhQ6
 5A4K3t+rj6W5oGXKwNtTaraLpMI6eywGhS81NE76+3hyPbAvZmPufP79QyL2dAIZ+esa
 m1IfIqGXApUaUfP6ZMlpeuur1dDRfbr8B1I/+cek6+VVCYesjPokQTtylhLu33sT017e
 nGlwoedav3BErdeeolezNxOjRozf3iNpm1CyskZjYO6ASjrhWTYQiVclp4+CKZu2wEOy
 YMGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796725114; x=1797329914;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BUL8hqSA0Nrukj+1UwFxcG2TrqzTYYXSy0NpfwtBuaI=;
 b=cmMrIe2oQ0wnwkCE+ZTaAttZyI9FXBRPL5PzvDBMazhD+8PRz1HS/Idc+7ilomR6gb
 dd42JcH+INlyqEx7bne3HkO0uycZQYNtTzM2Z0vAr9MSM4XWW0ZbpGy1ktA3opkjXES9
 6nwB9guVtS+GVfgjJFyTR/6TvasQFnpe6PHKfW3zchncU/LapOaiZRyBHoZMH1U3Nnlf
 d3CPUwNCTNHQ/FM80i75u94M7Aq3wAAd3bwNGIuXGCPj1CCAfmVtJk6ubj4TuWF8XxcX
 DGg5Rp5VDuUqhlnpiKmDJAp3MUVRIGsUyKtjzOBLmr7kqrRIBjitN75ZBDdvd6LSrz/1
 Zs/A==
X-Forwarded-Encrypted: i=1;
 AL+hErGdbNMipCZDPmzKbQdLhcRXkRjtcFxkPtY5cBtYkcrCBCqHxgEYRy682n5mdZidYyhsT9xbQKfe9F62fBXN@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGUuDqm3TNFCoBpdKk4xiioZGj3xpAQAgWhnJrQ9FI36qkHxDna
 taw4b8CtQT4dNwsMb4QQz/1jv8F5ZAbz4WYtMyFo+4jLvK3KrM3otmGSdNhbKsoBHCyHG9Tab/j
 7yCyowdV8b0exshbdO91wKLqIskUO9gW7BJo6YNUCkq+4gCzruW9bih72LL1iLAzY03Zj
X-Gm-Gg: AZFdTZcsJ66GZTd/zxr52GvSoLlrFAesshq+VOGzkDhOOOa4s3JOJZIBQ6zsUuOJFtz
 ADpV2ZcjcGpuhLN+8PnxVGKAnyPd1DgN5lAqDRXXgmPMD9UpNdaIGH4lBlI1xDAU4qFYPRVKktf
 F/jbcjPzuv0IKH3OmmWI7++YuxMEO1yasP6oG/nzIWg9kjhV4SaHzM37uF/fTcKd7XFS1wI16eN
 6XiBdipQkqwgdcsrp7LAdDuedcag1qKx//KdluiO5Tpovu5Xnfk6KxnZXeFlJUKlKbio8LNDvWl
 ZGZCMeyRyeuc6Q4joLlh0ZKk2z274BWzAuITe7URFXLUxnooJnlUorpEQFas7XoPmVkVm4Z7+wY
 48qK+GkH1eV7jvcODSPJloOnsc1BE0DOZT8N171fY0zacb21oZP8JsfqbWzk5HefBhWwlizYmuY
 ZT2j511BjPx8kPPOd6SQm8hyp+BKxHt4kmkp6fGyZJaTbG63Ir6Hu+DcTGa2bQ4lP8OMP5x/7Z0
 zfsJeBSeAExRP/j/+gLLR1UiyIspdLoxGqKZbSR2GmUFgEbmfjBmud3w37Nj09u70PlxnHsOY0L
 Fy7daniWbg8JVvAC0M7M6AeAcfrW+cgo147DdtE5tZ1LD4KFYYpm8PDcQ5QgULyN6UTGLokWHf7
 afDh1O/rSVUKtxuNruMRJH130i/pX1xedjOxKaRldobDhyvbFvWfHlYF1mJOZxlYjmbEY3pXu3q
 4odypXeida6dcZDUavysYwif1+RQYkjBB3ezc=
X-Received: by 2002:a05:6000:2411:b0:4a9:b6e8:7c6 with SMTP id
 ffacd0b85a97d-4d1e291c3bdmr27350035f8f.8.1796725113932; 
 Tue, 08 Dec 2026 02:18:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dd8da3e9cfsm5267608f8f.32.2026.12.08.02.18.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:18:33 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:18:33 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
X-Gerrit-Change-Number: 2383
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2383?usp=email>
X-Gerrit-Commit: 85e0771fbf75667609596d26974ff5e6709ea8b1
In-Reply-To: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
References: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkkwZmIxMGM1YzkyMmE0MzdiMGE3ZjA2Yzk5ZTJmNjkyYThiM2Y4NmFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a0cba56151a65b0fb529117750ac800554d2f227-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xasHQ-000000003op-2sHw
Subject: [Openvpn-devel] [S] Change in openvpn[master]: domain_helper: add
 doxygen comments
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3837031781233222172=="
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3837031781233222172==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="bPJGKD/TOvA="; charset=UTF-8

--bPJGKD/TOvA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2383?usp=3Demail )

Change subject: domain_helper: add doxygen =
comments
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

doma=
in_helper: add doxygen comments

Document that the domain name character ch=
eck also accepts non-ASCII
bytes, which its name does not suggest=2E

Chang=
e-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
Signed-off-by: Heiko Hund <=
heiko@ist=2Eeigentlich=2Enet>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383
Message-Id=
: <20261207212909=2E20927-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=2Eke=
rnel=2Eorg/openvpn-devel/20261207212909=2E20927-1-gert@greenie=2Emuc=2Ede
S=
igned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/doma=
in_helper=2Eh
1 file changed, 17 insertions(+), 0 deletions(-)




diff --g=
it a/src/openvpn/domain_helper=2Eh b/src/openvpn/domain_helper=2Eh
index be=
9c116=2E=2Eea21a22 100644
--- a/src/openvpn/domain_helper=2Eh
+++ b/src/ope=
nvpn/domain_helper=2Eh
@@ -21,6 +21,16 @@
  *  51 Franklin Street, Fifth Fl=
oor, Boston, MA 02110-1301 USA=2E
  */
 
+/**
+ * Check if a character is a=
llowed in a domain name
+ *
+ * Besides letters and digits, dots, dashes an=
d underscores are allowed=2E
+ * Non-ASCII bytes are accepted as well, so t=
hat UTF-8 encoded names pass=2E
+ *
+ * @param  c        character to check=

+ *
+ * @return bool to indicate if the character is allowed
+ */
 static =
inline bool
 is_allowed_domain_ascii(unsigned char c)
 {
@@ -30,6 +40,13 @@=

            || c =3D=3D '=2E' || c =3D=3D '-' || c =3D=3D '_' || c >=3D 0x=
80;
 }
 
+/**
+ * Check if a domain name contains only allowed characters
+=
 *
+ * @param  domain   NUL terminated domain name
+ *
+ * @return bool to =
indicate if the domain name is valid
+ */
 static inline bool
 validate_dom=
ain(const char *domain)
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2383?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
Gerrit-Change-Number: 2383=

Gerrit-PatchSet: 2
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <op=
envpn-devel@lists=2Esourceforge=2Enet>

--bPJGKD/TOvA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2383?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">domain_helper: add doxygen comment=
s<br><br>Document that the domain name character check also accepts non-ASC=
II<br>bytes, which its name does not suggest=2E<br><br>Change-Id: I0fb10c5c=
922a437b0a7f06c99e2f692a8b3f86ae<br>Signed-off-by: Heiko Hund &lt;heiko@ist=
=2Eeigentlich=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2E=
org&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383<br>M=
essage-Id: &lt;20261207212909=2E20927-1-gert@greenie=2Emuc=2Ede&gt;<br>URL:=
 https://lore=2Ekernel=2Eorg/openvpn-devel/20261207212909=2E20927-1-gert@gr=
eenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede=
&gt;<br>---<br>M src/openvpn/domain_helper=2Eh<br>1 file changed, 17 insert=
ions(+), 0 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/domain_he=
lper=2Eh b/src/openvpn/domain_helper=2Eh</span><br><span>index be9c116=2E=
=2Eea21a22 100644</span><br><span>--- a/src/openvpn/domain_helper=2Eh</span=
><br><span>+++ b/src/openvpn/domain_helper=2Eh</span><br><span>@@ -21,6 +21=
,16 @@</span><br><span>  *  51 Franklin Street, Fifth Floor, Boston, MA 021=
10-1301 USA=2E</span><br><span>  */</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Check if a character is allowed in a domain name</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * Besides letters and digits, dots, dash=
es and underscores are allowed=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * Non-ASCII bytes are accepted as well, so that UTF-8 encode=
d names pass=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  c        c=
haracter to check</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool to =
indicate if the character is allowed</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ */</span><br><span> static inline bool</span><br><span> i=
s_allowed_domain_ascii(unsigned char c)</span><br><span> {</span><br><span>=
@@ -30,6 +40,13 @@</span><br><span>            || c =3D=3D &#39;=2E&#39; ||=
 c =3D=3D &#39;-&#39; || c =3D=3D &#39;_&#39; || c &gt;=3D 0x80;</span><br>=
<span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Check =
if a domain name contains only allowed characters</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * @param  domain   NUL terminated domain name</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ * @return bool to indicate if the domain name is va=
lid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><s=
pan> static inline bool</span><br><span> validate_domain(const char *domain=
)</span><br><span> {</span><br></pre><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail">change 2383</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0fb10c5c922a437=
b0a7f06c99e2f692a8b3f86ae </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2383 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>=

<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeige=
ntlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--bPJGKD/TOvA=--


--===============3837031781233222172==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3837031781233222172==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3837031781233222172==--

