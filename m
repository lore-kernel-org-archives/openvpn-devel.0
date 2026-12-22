Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B854606A334
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RS01aDaT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iAWxdPpd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MgDvLKrB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Y9PSCr8+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=O6OiqyZwlQJS7D99wxws4oAyjWmhhQvytscRADhBLDs=; b=RS01aDaTjYzVh6Dxo1nz0NXK7n
	1ZsOabjQlY46y+fyQJl/A9VkIWvAr4hjc8GbQpNDK3nXQBMppkiP1fa85Jx+Ih6KKZYVsCYAcPZGV
	wrboISAgNNBrE8tV96kAJUxTlm32K07qGTP4goneFPHVvGS87WP1POSHPvGoMncEw1Zo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg8vc-000000002r9-1lDW;
	Tue, 22 Dec 2026 23:05:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg8vP-000000002py-0grV
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 23:05:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CKhhbDuh5yDjHaK7lMWIvLCBfofustrz5+8dxBS2pFI=; b=iAWxdPpd9rt3Qnw55s5n88vnUV
 A8O5OG4GPmG2z/IGYMhSYflYuOkpQOTRVdlN/o5I4Qg+PV80qQLQmcu9Qwe3usW2bzV57Td1AU2Wg
 A/nZiHDKR2ms0AhECA/+QI5279xhA9FhSJTnrrM1Q8tNMUqozAcIdOeHJdc+T8oLxVPg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CKhhbDuh5yDjHaK7lMWIvLCBfofustrz5+8dxBS2pFI=; b=MgDvLKrB6cAh45ndhJUarw+VoR
 lhKsJ7gk2hmjRWs5eN+GlGWUqn24WyKALL6RvhjsU7GnmWS+5XxArFXENfbEMfhvpc4XwsrhgGwEA
 qkBlxbqEej/hZExYo9L12wA2aoF9Gd308yi5tGdaYVXviwIjnWEtNg7A8C+YxrS+QH8k=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg8vN-000000002uR-3tH9 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 23:05:43 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so968910f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 15:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797980735; x=1798585535; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CKhhbDuh5yDjHaK7lMWIvLCBfofustrz5+8dxBS2pFI=;
 b=Y9PSCr8+WuQRghY93rWMcnl9ugEaYLvllKVPp09/uetAGRc/gpi1NatarYj75Q8QPe
 tfBLBAgyencA2jrfeqGHFFmutELO2fl/atzGy0yGUdsI7+9DzEqGfZWM7zl/6wtt/ncT
 /4m2Lf/L2rSZ+o44nVgzlh+Df9Lv7MIwKF2BAgYGmcZvZ1FKftvAcmxkhsG8AkGwBiLf
 /kePVYL4NzqqN3ROr2KP7xN9LfyPTrDVGqxCAkvSsr/41fWSSrSQNoznctdOTgEY2uH7
 HwwF8WiEUt/Z7tf4OCt9dGWPsmiXBDnW6pJ8TvtKYL8N/gwOJgXmXDMpJtU/nfcoCI1I
 0S9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797980735; x=1798585535;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CKhhbDuh5yDjHaK7lMWIvLCBfofustrz5+8dxBS2pFI=;
 b=vTq50F6de8YnweTPQDJWOFPCOQ1jIpxL5TYAP2fsGWM9D0411SQpQSDniK6CQdKkjt
 jhp+bg2J+dEyGjbvD51pkEemLZ0F11G7XSbe04Oo1lEbDEApgwaZ+KxjKGyE4HEutdhr
 r+RrO3oHQMrvZE9NuKHhjIozt9m2kBBvcAL+u0E1AvqsvigBR+BUkMEvYzGM955BLvzd
 tFCF9/m1Tjw0ri8lB9KxJv7LRofh8vdgmUa95jj5B9Oy4WxybX1VPrbFZDcH8h8r6Ir+
 v+oKUuF6vah/jhYXMMDjLv3rbLukIK29MMXid925etlYa7hyAFnCSJYAVmHVvukqHxd/
 gBJQ==
X-Gm-Message-State: AB4q+uEnNqe2IOdlZEQHqqrQ3nirXIMlRU9VWvJqyFEwAE9OFhCyiK4e
 SGvNx7hsVnHyXiESekwziy51hdtwpYqOiPio5MmmeRclq8nW1EMzADWGB2fVxx91GfmB7o8nuUk
 ga43AwXT+aUdNrZRkd2OVD6NcJBsSH8C11pr7LpNUb0xIlCfAd4iqVdPjRusDUUZU0xDa/1te7g
 8ml1AntQ==
X-Gm-Gg: AZFdTZfyHnJhmt4SPbf3uq2hG2T/xtoLh/N2qj7ExuRMo1zBaj7wuoG5SVUJ5KNACCQ
 3kuMEp06dT3oxltdOnQ4BcIq/ZEoXTgkGC/Jr0BTJmtkvwP9dPvY+ak9xWOEEQryuFdKyVBYDZP
 Z5o7ofzqLOngf6Sv2+rkVEtbwZ0eO8b5J/ZivYG7mC5cf+M3/sqzorSjbv+dr2XymR98VK9YGCX
 uU1+bv2EdzBp1pwjYdi0fWhizQ8m2dEBaHz9b+h26P2mWWX6nN+gWvke9eaLBfBeJyR+znlZFtz
 I5axmiGNLJYp5gOWpj9WW1SorU9DGnB6797kv44f7v0Bmf6uMuaugfkfCLMta6Q3g367BF1OKV+
 of9rCoeMrOPaU0nty4MKej4/yVHZj29OD/z1K5XAXlPp02RuzojZ7LKF9VQEECQMXzBy+t9rqQJ
 VYfGYVMXd6zRW8TwWTRD1h8lXWMKu/PdeL7lGGzIq0V1ufyZ5bUl+87q9bc6KRuuHYqwTuSGXE4
 2eX+52PTB6Gi6eu/Xf98HaYUQQICA/W/I3RI7sJHKU0kpy2hGhENsyy5Wm2xetu/6oCBOzWSufE
 IfJxNn6JLlCwKiaaiE5hKIjGsDk8J8hysXxtx3BRo5D0rC3VNwLYFJJtbPnG6q/eXPFfWDJqHzo
 5XhuyPqjlJtgx3ztyh28JGZ20m0PfPMO3r1Y1HdSQlS68ihtx0etIjYcVK5nLU0V5cSHELmPRdd
 sNYFudqKVQeTHiA448FS8pu7tRDzzms3bDd8zMKw==
X-Received: by 2002:a5d:64c3:0:b0:4ed:8e9c:3788 with SMTP id
 ffacd0b85a97d-4f00def1e9dmr6147695f8f.53.1797980735171; 
 Tue, 22 Dec 2026 15:05:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm7303304f8f.41.2026.12.22.15.05.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:05:34 -0800 (PST)
X-Google-Original-From: "Herman Semenoff (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 23:05:34 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I92fbd59e488d2e61cb1ea98e24692507386414b5
X-Gerrit-Change-Number: 2467
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2467?usp=email>
X-Gerrit-Commit: 4b29a66bf59a214b1683d3fe95f7fae41c3feeb7
References: <gerrit.1797980733000.I92fbd59e488d2e61cb1ea98e24692507386414b5@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTgwNzMzMDAwLkk5MmZiZDU5ZTQ4OGQyZTYxY2IxZWE5OGUyNDY5MjUwNzM4NjQxNGI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c2405a4eecef64112b8abe28e1f1ec30e8a67109-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg8vN-000000002uR-3tH9
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: compact
 VERIFY_PERMISSION call sites in add_option()
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Herman Semenoff \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net
Cc: "Herman Semenoff \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8108010390461562721=="
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8108010390461562721==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3yHnsJkcq20="; charset=UTF-8

--3yHnsJkcq20=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2467?usp=3Demail

to review the following change=2E
=


Change subject: options: compact VERIFY_PERMISSION call sites in add_opti=
on()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options=
: compact VERIFY_PERMISSION call sites in add_option()

Pass a pointer to a=
 stack-allocated verify_perm_ctx struct instead of
7 invariant arguments at=
 every VERIFY_PERMISSION() call site inside
add_option(), reducing call-sit=
e argument setup from 9 to 3 arguments=2E

Measured on OpenWrt 24=2E10=2E5 =
(mipsel_24kc, musl, mbedTLS, --enable-small):
- ELF LOAD[0] (=2Etext+=2Erod=
ata): 355,456 B -> 349,184 B (-6,272 B)
- =2Eipk size: 197,846 B -> 197,530=
 B (-316 B)
- data=2Etar=2Egz: 197,229 B -> 196,901 B (-328 B)
- Router RSS=
 (3-run median): RssAnon 320 kB, VmData 316 kB (no regression)

Change-Id: =
I92fbd59e488d2e61cb1ea98e24692507386414b5
---
M src/openvpn/options=2Ec
1 f=
ile changed, 27 insertions(+), 0 deletions(-)



  git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/67/2467/1

diff --git a/src/openvp=
n/options=2Ec b/src/openvpn/options=2Ec
index 68d8062=2E=2Eddbbfc8 100644
-=
-- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -3470,6 +3470=
,17 @@
         }                                                          =
                           \
     }
 
+struct verify_perm_ctx
+{
+    const=
 char *file;
+    int line;
+    const uint64_t allowed;
+    uint64_t *fou=
nd;
+    const msglvl_t msglevel;
+    struct options *options;
+    bool i=
s_inline;
+};
+
 static bool
 verify_permission(const char *name, const cha=
r *file, int line, const uint64_t type,
                   const uint64_t a=
llowed, uint64_t *found, const msglvl_t msglevel,
@@ -4044,12 +4055,28 @@
 =
#pragma GCC diagnostic ignored "-Wsign-compare"
 #endif
 
+static bool
+ver=
ify_permission_ctx(const struct verify_perm_ctx *ctx, const char *name, con=
st uint64_t type)
+{
+    return verify_permission(name, ctx->file, ctx->li=
ne, type, ctx->allowed,
+                             ctx->found, ctx->msgl=
evel, ctx->options, ctx->is_inline);
+}
+
 void
 add_option(struct options =
*options, char *p[], bool is_inline, const char *file, int line,
          =
  const int level, const msglvl_t msglevel, const uint64_t permission_mask,=

            uint64_t *option_types_found, struct env_set *es)
 {
     stru=
ct gc_arena gc =3D gc_new();
+    const struct verify_perm_ctx vp_ctx =3D {=
 file, line, permission_mask, option_types_found, msglevel, options, is_inl=
ine };
+#undef VERIFY_PERMISSION
+#define VERIFY_PERMISSION(mask)          =
                               \
+    {                                    =
                               \
+        if (!verify_permission_ctx(&vp_ct=
x, p[0], (mask)))              \
+        {                                =
                               \
+            goto err;                    =
                               \
+        }                                =
                               \
+    }
     const bool pull_mode =3D BOOL_=
CAST(permission_mask & OPT_P_PULL_MODE);
     msglvl_t msglevel_fc =3D msgl=
evel_forward_compatible(options, msglevel);
 

-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2467?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: I92fbd59e488d2e61cb1ea98e24692507386414b5
Gerr=
it-Change-Number: 2467
Gerrit-PatchSet: 1
Gerrit-Owner: Herman Semenoff
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>

--3yHnsJkcq20=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Herman Semenoff would like Ar=
ne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2467?usp=3Demail">View Change</a></p=
><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spa=
ce: pre-wrap;">options: compact VERIFY_PERMISSION call sites in add_option(=
)<br><br>Pass a pointer to a stack-allocated verify_perm_ctx struct instead=
 of<br>7 invariant arguments at every VERIFY_PERMISSION() call site inside<=
br>add_option(), reducing call-site argument setup from 9 to 3 arguments=2E=
<br><br>Measured on OpenWrt 24=2E10=2E5 (mipsel_24kc, musl, mbedTLS, --enab=
le-small):<br>- ELF LOAD[0] (=2Etext+=2Erodata): 355,456 B -&gt; 349,184 B =
(-6,272 B)<br>- =2Eipk size: 197,846 B -&gt; 197,530 B (-316 B)<br>- data=
=2Etar=2Egz: 197,229 B -&gt; 196,901 B (-328 B)<br>- Router RSS (3-run medi=
an): RssAnon 320 kB, VmData 316 kB (no regression)<br><br>Change-Id: I92fbd=
59e488d2e61cb1ea98e24692507386414b5<br>---<br>M src/openvpn/options=2Ec<br>=
1 file changed, 27 insertions(+), 0 deletions(-)<br><br></pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/67/2467/1=
</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap=
;"><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</sp=
an><br><span>index 68d8062=2E=2Eddbbfc8 100644</span><br><span>--- a/src/op=
envpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><=
span>@@ -3470,6 +3470,17 @@</span><br><span>         }                     =
                                                                \</span><br=
><span>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+struct verify_perm_ctx</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const char *file;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   int line;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    con=
st uint64_t allowed;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    uint64_t *found;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    const msglvl_t msglevel;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct options *options;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    bool is_inline;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+};</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span> static bool</span><br><span> verify_permission(const c=
har *name, const char *file, int line, const uint64_t type,</span><br><span=
>                   const uint64_t allowed, uint64_t *found, const msglvl_t=
 msglevel,</span><br><span>@@ -4044,12 +4055,28 @@</span><br><span> #pragma=
 GCC diagnostic ignored &quot;-Wsign-compare&quot;</span><br><span> #endif<=
/span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic bool</span><br><span style=3D"color: hsl(120, 100%, 40%);">+verify_per=
mission_ctx(const struct verify_perm_ctx *ctx, const char *name, const uint=
64_t type)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    return verify_permissio=
n(name, ctx-&gt;file, ctx-&gt;line, type, ctx-&gt;allowed,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                             ctx-&gt=
;found, ctx-&gt;msglevel, ctx-&gt;options, ctx-&gt;is_inline);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span> void</span><br><span> add_option=
(struct options *options, char *p[], bool is_inline, const char *file, int =
line,</span><br><span>            const int level, const msglvl_t msglevel,=
 const uint64_t permission_mask,</span><br><span>            uint64_t *opti=
on_types_found, struct env_set *es)</span><br><span> {</span><br><span>    =
 struct gc_arena gc =3D gc_new();</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    const struct verify_perm_ctx vp_ctx =3D { file, line, per=
mission_mask, option_types_found, msglevel, options, is_inline };</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#undef VERIFY_PERMISSION</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+#define VERIFY_PERMISSIO=
N(mask)                                         \</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    {                                        =
                           \</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (!verify_permission_ctx(&amp;vp_ctx, p[0], (mask)))    =
          \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{                                                               \</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            goto err;        =
                                           \</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        }                                         =
                      \</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span>     const bool pull_mode =3D BOOL_CAST(permissio=
n_mask &amp; OPT_P_PULL_MODE);</span><br><span>     msglvl_t msglevel_fc =
=3D msglevel_forward_compatible(options, msglevel);</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2467?usp=
=3Demail">change 2467</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2467?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I92fbd59e488d2e61cb1ea98e24692507386414b5 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2467 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Herman Semenoff </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--3yHnsJkcq20=--


--===============8108010390461562721==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8108010390461562721==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8108010390461562721==--

