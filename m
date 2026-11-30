Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CCD606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YE3qJGs1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NY+gaoWi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eHhncQ7k;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Q/z3o2HE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=QbUgjfclv53nAW0lveXH2+8/7vPJ1FsyxPFgHl+28Y0=; b=YE3qJGs18XlsVAMAwQzLfFM6zk
	WI2gIdnHvHicZ41znC+7iHoYy8qLjHMA88BG0B9+wK32u1CyC3E1GeRKUpKSi2c1F0olJ4Nh6xvXZ
	GOkWcK6UNQEUuMZZideZQ4DJCboWlzeWRgtRcVYwHKnAVC+dEO5L9J7rD2X9rIbw6Sdc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY8xU-000000001p0-1Bl8;
	Mon, 30 Nov 2026 21:30:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY8xT-000000001ou-0p0S
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:30:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KTkl6g8N6SN/6Ck88Ibr0GFCWCnOzLcN0I2vpYlZUys=; b=NY+gaoWitYS+faCwhkNIT/3iaF
 5TBdsS3NX/V22Wtn6t1QyzjVQkfA6S/jdzxqiYxv1mFjkGzte02fmtmQj471u3xdeZBW3fp6McOj3
 8xps8r0e1jkVxTtk4alkN81XS6hJ0rXOCE2M3oI1Yu5uiUcc10qstxs+c5lpqe5D6NfQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KTkl6g8N6SN/6Ck88Ibr0GFCWCnOzLcN0I2vpYlZUys=; b=eHhncQ7kKOkV2VvlURHiTpG/Z8
 5bcVLbN9qk+6FdGnysSOpJF6vw+8QiTYRqu+TIOWI74jvTCnoMgLkh+3FUc4lQU7XDXqm+DXHTGRb
 u/sChES99I2ihOS2T348I1fyrVXf3eHJfNVsr0U8itcRGDQMpw1/Kjy2GawsHaIxd/hc=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY8xS-000000000LI-1CMI for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 21:30:47 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so6778441f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 13:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796074240; x=1796679040; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KTkl6g8N6SN/6Ck88Ibr0GFCWCnOzLcN0I2vpYlZUys=;
 b=Q/z3o2HER+O07JmnLa2MlDUM5RcuQjXywTftQmLdphKeYy2tXGPboZo8o1219mmSR3
 CypMLWD9uoD0oa49lPOLIocsBX+n6+hrO/n7rfVPEqN0gwIh5JyYs2cm8aWGEkr5NXfW
 joNA6LXYHVdgOs4NwX4yTJavGcAJuqroa30LPMMO4Mz+0fqyo7SKC4TGBjUuor4Lgi/9
 vpmoT0yieeGHieClbyRziBx8DgWIdU02HReOBlnttKoGbYDkdgnW6wQQNtdDg2hD9Gfk
 omO7ZOLm1y6YaJN8wCSBA5ysjLHRMP3l/pYBv2Lsreilu//ygIU7CH1HFJKWLRXzZJe9
 LMgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796074240; x=1796679040;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KTkl6g8N6SN/6Ck88Ibr0GFCWCnOzLcN0I2vpYlZUys=;
 b=guwxnGoe5YLAx037o7Z53JrsitFxhuwuRHWu6dmWp1QkQlRiKrpdR3G4ZOaCIO1w99
 NqpkUcmRY1L1MZ1/gzfE0onUjHPFO2UOShsPMjgfDBoNDbo9XqJwnW/7u6drkWZpGfP1
 cIl5htfKv+PZMgK0KTCJUkW3ag8/fPrXtb9lTRfhShU8TtCzvonz1UzbneHOfppO3uR6
 A73I+FdkNrB3wAb9QzqLPmmfRlF+OWenyyXeGg7I4iXNs7fqvxc9QmL3Srsp22HEB3eY
 yowQRpa+NjrS/bDTVBlhjzSMpV3Qp2mzxplaPnL4Op06ZWPs/K6I2/LrFn8SX0N1fVPy
 p5Kg==
X-Gm-Message-State: APuU4Z+RbM9rXn6GBh0velrvgPRlJH7wC05yskTq4j1GMbyHawV5B+q2
 aqZ/aLsjLIEGIqTVdVLSdcLCJ1R5T1Z15Gr/70puP2BUmWOBAHjKz5kQPjOQ5fbxCmKntaoWVK3
 9bfUEWbUiOTS5UFLRSUwQWrbg6ngaXiD1CgvV78kQvUU/se/+h6oB+FRZlYZKrLayjXrUYn384D
 PxAzHDBw==
X-Gm-Gg: AZFdTZcRaBZfTW+J7rJ4nvba/PGwXVNeuPm6vqbypEFLUWo5Fp8zBLqF0wph6BtW5N5
 MFliU3Cm37yJsrQHsUYEpyfHQ91uQtJdiZxrwfirv+cRF2B4YB40rxDsMQijGzB3GMW7lMJ92qq
 /H4g/MSZuvB4e5Va8KbvoGv26Buq71joOqbRP1cKf90Hqmcm/0YMB3TxUm+zqjcRIBEBzZTSXte
 HG9K06J6mW8LDe3ophGiSFInuCr66DZ114Mx2t7C+Ki5ShqltU0nNwZBRROSEf94wLFLWK3Vgdh
 hdqBp900uFQTrREfLzqchaz37j7/4SCQlndWKV2BviFdNabreVQt/kGeaWAqnEr+sohmFV4/Y7S
 WfOeR6GGcXMm0fmdWmILJFkXsA51++wnsMS5rT9HOqQybjxkZmxnS89k5gd8MBt5hbzgihQF0kt
 YQ/j1hRPJtuqPelvSe2Gy6Y1bdiWmAbuT2wmheGlglmRB/Bz6BWhi0M91b7zscqNmDYqJ3WcD38
 ikqCn9EcF/FVoXhWRJfsFM9nfNmBvTJoXNEfQPICLpLSCHeXRtV4SEBCPjARVg/A6eFX3uli7eu
 1vVTqZbvhe2hMKq8Pl7bgXWjFWKiygQ+fQDn24LT7ZnKMXOhQk1lhsxvBb112jbdJfBRbCvt//P
 UEvRoV/JfyPQ4NnybGbBEc5bkcmuKHc50dEUUGx3lUxiIrc9lJUqA/B9X0q5RF23vU+mbd1yU8G
 1/cuZxOA8d7k9cQME=
X-Received: by 2002:a05:6000:2085:b0:49b:f7e8:6f3d with SMTP id
 ffacd0b85a97d-4aa579a93b8mr76381524f8f.18.1796074239602; 
 Mon, 30 Nov 2026 13:30:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm64239533f8f.56.2026.11.30.13.30.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:30:39 -0800 (PST)
X-Google-Original-From: "Heiko Hund (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 21:30:39 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae
X-Gerrit-Change-Number: 2383
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2383?usp=email>
X-Gerrit-Commit: 7c02e362deea801a43b2e3cfd3851a7565c72fa4
References: <gerrit.1796074236000.I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkkwZmIxMGM1YzkyMmE0MzdiMGE3ZjA2Yzk5ZTJmNjkyYThiM2Y4NmFlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <57b4737437f3b8a0fdd2ca887a9794dad52778ac-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY8xS-000000000LI-1CMI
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
From: "Heiko Hund \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: heiko@ist.eigentlich.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Heiko Hund \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4598538000060697690=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4598538000060697690==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="GvB6UgYjbf4="; charset=UTF-8

--GvB6UgYjbf4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2383?usp=3Demail

to review the following change=2E
=


Change subject: domain_helper: add doxygen comments
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

domain_helper: add doxygen comment=
s

Document that the domain name character check also accepts non-ASCII
byt=
es, which its name does not suggest=2E

Change-Id: I0fb10c5c922a437b0a7f06c=
99e2f692a8b3f86ae
Signed-off-by: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
=
---
M src/openvpn/domain_helper=2Eh
1 file changed, 17 insertions(+), 0 del=
etions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/83/2383/1

diff --git a/src/openvpn/domain_helper=2Eh b/src/openvpn/do=
main_helper=2Eh
index be9c116=2E=2Eea21a22 100644
--- a/src/openvpn/domain_=
helper=2Eh
+++ b/src/openvpn/domain_helper=2Eh
@@ -21,6 +21,16 @@
  *  51 F=
ranklin Street, Fifth Floor, Boston, MA 02110-1301 USA=2E
  */
 
+/**
+ * C=
heck if a character is allowed in a domain name
+ *
+ * Besides letters and=
 digits, dots, dashes and underscores are allowed=2E
+ * Non-ASCII bytes ar=
e accepted as well, so that UTF-8 encoded names pass=2E
+ *
+ * @param  c  =
      character to check
+ *
+ * @return bool to indicate if the character =
is allowed
+ */
 static inline bool
 is_allowed_domain_ascii(unsigned char =
c)
 {
@@ -30,6 +40,13 @@
            || c =3D=3D '=2E' || c =3D=3D '-' || c=
 =3D=3D '_' || c >=3D 0x80;
 }
 
+/**
+ * Check if a domain name contains o=
nly allowed characters
+ *
+ * @param  domain   NUL terminated domain name
=
+ *
+ * @return bool to indicate if the domain name is valid
+ */
 static i=
nline bool
 validate_domain(const char *domain)
 {

-- 
To view, visit http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail
To unsubscribe, or =
for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit=
-Branch: master
Gerrit-Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86ae=

Gerrit-Change-Number: 2383
Gerrit-PatchSet: 1
Gerrit-Owner: Heiko Hund <he=
iko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2En=
et>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--GvB6UgYjbf4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Heiko Hund would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">domain_helper: add doxygen comments<br><br>Document that the doma=
in name character check also accepts non-ASCII<br>bytes, which its name doe=
s not suggest=2E<br><br>Change-Id: I0fb10c5c922a437b0a7f06c99e2f692a8b3f86a=
e<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>---<=
br>M src/openvpn/domain_helper=2Eh<br>1 file changed, 17 insertions(+), 0 d=
eletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/83/2383/1</pre><pre style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/dom=
ain_helper=2Eh b/src/openvpn/domain_helper=2Eh</span><br><span>index be9c11=
6=2E=2Eea21a22 100644</span><br><span>--- a/src/openvpn/domain_helper=2Eh</=
span><br><span>+++ b/src/openvpn/domain_helper=2Eh</span><br><span>@@ -21,6=
 +21,16 @@</span><br><span>  *  51 Franklin Street, Fifth Floor, Boston, MA=
 02110-1301 USA=2E</span><br><span>  */</span><br><span> </span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/**</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+ * Check if a character is allowed in a domain name</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ * Besides letters and digits, dots, d=
ashes and underscores are allowed=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * Non-ASCII bytes are accepted as well, so that UTF-8 enc=
oded names pass=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @param  c      =
  character to check</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * @return bool =
to indicate if the character is allowed</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ */</span><br><span> static inline bool</span><br><span=
> is_allowed_domain_ascii(unsigned char c)</span><br><span> {</span><br><sp=
an>@@ -30,6 +40,13 @@</span><br><span>            || c =3D=3D &#39;=2E&#39;=
 || c =3D=3D &#39;-&#39; || c =3D=3D &#39;_&#39; || c &gt;=3D 0x80;</span><=
br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+/**</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Che=
ck if a domain name contains only allowed characters</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * @param  domain   NUL terminated domain name</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ * @return bool to indicate if the domain name i=
s valid</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><b=
r><span> static inline bool</span><br><span> validate_domain(const char *do=
main)</span><br><span> {</span><br></pre><p>To view, visit <a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail">change 2383</a>=2E =
To unsubscribe, or for help writing mail filters, visit <a href=3D"https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsc=
ope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2383?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:=
none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-B=
ranch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I0fb10c=
5c922a437b0a7f06c99e2f692a8b3f86ae </div>
<div style=3D"display:none"> Gerr=
it-Change-Number: 2383 </div>
<div style=3D"display:none"> Gerrit-PatchSet:=
 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@i=
st=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--GvB6UgYjbf4=--


--===============4598538000060697690==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4598538000060697690==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4598538000060697690==--

