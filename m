Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A28B606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F9MWOZya;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MqpfGAAt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TBfkDXTS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=HaO28NFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f7MauEfwACLVTUHfeIXPDIJYHCDTCtIH0mKQpaxx80s=; b=F9MWOZya67INPdoif2HKXPElzk
	Nw7gZxnLqP9AzMwjtKQoVQyCwbpXFjBTQbblZ6FqH/9dKzmoYy0Q8/InogAKc2mGge1Olo0N2AZMe
	wgTL7NdtOZavmQoepDDjupf6rGUtLOsgxG7ZsRAxmf6bf/Cj09GfKjvxtcfEzjyiFZr0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzNt-000000006an-1KhO;
	Mon, 30 Nov 2026 11:17:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXzNr-000000006aa-2wuz
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:17:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FT06i/AFkbp8F871HcKlwVY0cGR3JT+3eGM6cdI/34Y=; b=MqpfGAAt9EPhU0lGApLnM6Vnkb
 OyJsRoIkjNn3/I9SzJFa0Wr9nRC7jluqKFE6ooMNTUdSCWcW6vSFMcqChPqcwbgTPonWUqCyR7Xy7
 GGrFe9ernuEX6eM95l6nxKJXJV8wTGf4lYaT0BsdYptNbovQCQPO/mOG1C75yzlCGZdI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FT06i/AFkbp8F871HcKlwVY0cGR3JT+3eGM6cdI/34Y=; b=TBfkDXTSA4vOUwhOW7OsZtXlhm
 Wokzt4rhdY4SpHKDk1uLK0c9y64jhSupnRQQH4YMkfoL6mYQPePHlfQWUjJaPxkePsrqw3uvbhQNP
 EUzfl4qSBDqald+WWBCoKt2iWhJpKnt3nEQ++od3CuXYaOymapojVotZilAPKB1JWhvc=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXzNo-000000001BN-3olq for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:17:23 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so60495515e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 03:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796037434; x=1796642234; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FT06i/AFkbp8F871HcKlwVY0cGR3JT+3eGM6cdI/34Y=;
 b=HaO28NFl6641SsgRl4sP8wbWkRNmWCJUnmQq+KXQp37fAm4fLHE7cOTeSx/vtZuicJ
 Y7xYYfl3rq0Tn5ylt+g3GBtUH3sjnaZ+Zsy/aa/52oV0xKYc4HmhWuw0ADOBW6fEzmZS
 Ozm7+CsbbpOpI4BAWPQGx25QHLOu1iud+p4zI15GoxFKOsSQX+zQG8hXABHuLA9ycmue
 ftsW5i2rGQv4nOQPLjz91+OsZqy7XVxcnNST8YaaVt7Ii1OkY31Z0r4e0EtvOlTdP9jj
 A0WYOwetF/JvjZjszU5bn6uCNHJj7lI8aabSWIEQDYB0ujlBVB8ETpChMi1zXFPcGNzT
 Q+KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037434; x=1796642234;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FT06i/AFkbp8F871HcKlwVY0cGR3JT+3eGM6cdI/34Y=;
 b=GfTQRXUuqa6VNKpSBTW41XmzGEk/L0amd/QuAD7xXGhCPTcSHkruwpDoBKyv2gfXO9
 2RPKn2i8fpBexqZh44TSgIOgH9dDhnvc0xFPe/43LGyTsxLJmkzyu7zXu05YO2vyLbeJ
 AMWqlPAJkvYZWYUEogumi0g83ZLkWSmXPcQFywPLZJIlls4nAa06t7lGV6vfEanVsOGU
 9PgoEpyLjY0Z72uUSNVb+sm7emdmLtxScuHwb4Ex3BwfP95+9p1m+3A6NUQgkAw3DBxj
 Fp63TYdLAz0TL+msGIYfJE5THT+r4xDdpygGNrEJj8FRh4sGFm100cA5KbGahWv+iDuK
 A+uA==
X-Forwarded-Encrypted: i=1;
 AL+hErG73oed5+6XD92naWJuUG4ynaXGgsRMylH3Lk5wwoAbnrfMkjXEZdt1obIWsWHoHPf5bxkVlVanxDNSfmGf@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8dVTycCyt+SgfznSghzzzoB6WK+ttOiuF2wcQ5fwDfxY1pJ0L6
 jaxCnkTwproIkRk7WizEBBcwYd0LY8yzmv1TvPRQ2RlMHMm5xpe8MQMr5wyeLMbY9YZBO9mOEyx
 N7pSnR6/gk9epVzGJgAhW0sl/kIcz6SU72AzgTq5fV91DolmryfLg72AK00MliFZh1tsJ
X-Gm-Gg: AZFdTZcXehuz/5UMPjG6+g9PQ9FzD8r9U35agdt17uU1bEyPnSluLEchpcxTMrxhcoP
 RHDGQjX/dj6odMLX3hVlhA4oXixYHTR9dM/dLmMSkkEtORbD/yKXruf5jvwkR34/sbRcIG2uNcE
 wsiCcHLPMXTS2sp1+304p62E5nKohzW2rvJ+QRQT3pQ0igJZoIRpjOBIJoYtvlviERx1dn41I0m
 3g4kjjDe3K4eyjW29LRnNkxzc56hPbXHUO4O2xGDYATMsdqX69w5A3gqmoak6unhLHp+tqn6txR
 GhqxA4vKbSHsvC41Vbo8OQn/ElXS+c7Qx0ZdnUW225l4xjI+oa/79H9zZMjPOzZPyAUa9D131/J
 0WTtVH18+SdnvlX4Nm3jRJwO87GCVs0f6DxpUmmsEruXvMN7DaZTBZQOBc+idZppzzGhchPpCay
 65c77jiEZmNFJ6/DrzZcB3d1JJUb2/Sqa1oR2Q6V/W+M4oPR6GcE2Ih+hsXRezqCnIqCm0TE+YB
 4HtOmaWozDglLsjzf0EUawoc+F/SnOP4vG2IAKl9oTrhIwmgVTF9aRnxzIQSNW1mUk8rwc29gLH
 LEKbFjpAdkR8QMhUwYzaWQoFPg5mNSSc2ENwt+VMh4PaRjpDD4JBSgSqmgzITVGGHzIQ2s6E11b
 LVRUnwjRWC1FdevfV6dObyaMOn4IEaGvV5H85jtjjDt5e8LMWmNwF9va9VTlWRhwMjV9hXNTy3p
 AHRFXc17kD8a9UhOA=
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id
 5b1f17b1804b1-4bb88786ddemr609991695e9.0.1796037434087; 
 Mon, 30 Nov 2026 03:17:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm989664795e9.12.2026.11.30.03.17.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:17:13 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 11:17:13 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I2088345f10a630241fbddde68336ea7c1f7b449d
X-Gerrit-Change-Number: 2204
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2204?usp=email>
X-Gerrit-Commit: 0285bec5a0956f41559ba5434d0baf91d6975db9
In-Reply-To: <gerrit.1794861212000.I2088345f10a630241fbddde68336ea7c1f7b449d@gerrit.openvpn.net>
References: <gerrit.1794861212000.I2088345f10a630241fbddde68336ea7c1f7b449d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0ODYxMjEyMDAwLkkyMDg4MzQ1ZjEwYTYzMDI0MWZiZGRkZTY4MzM2ZWE3YzFmN2I0NDlkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2d9628413cd0b5d20ef5f20445d5399e080d9ca0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXzNo-000000001BN-3olq
Subject: [Openvpn-devel] [S] Change in openvpn[master]: dco: don't access
 tls_multi in dco_get_peer_stats() during a restart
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com,
 bailetti.tommaso@gmail.com, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Tommaso Bailetti <bailetti.tommaso@gmail.com>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5227829893215566417=="
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5227829893215566417==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="IuwkD6YhAVI="; charset=UTF-8

--IuwkD6YhAVI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2204?usp=3Demail )

Change subject: dco: don't access tls_multi=
 in dco_get_peer_stats() during a restart
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

dco: don't access tls_multi in dco_get_peer_st=
ats() during a restart

On a restart init_instance() registers the manageme=
nt callbacks before
the restart pause, while c2=2Etls_multi is still NULL: =
close_instance()
freed it and do_init_crypto_tls() has not created the new =
one yet=2E
A management "status" command during the pause therefore calls
d=
co_get_peer_stats() without a tls_multi=2E

With --persist-tun the DCO inte=
rface survives the restart, so the Linux
and Windows implementations get pa=
st their interface checks and
dereference the NULL tls_multi; FreeBSD hits =
ASSERT(c->c2=2Etls_multi)
even without --persist-tun=2E Either way openvpn =
dies=2E

Return an error when there is no tls_multi, as when there is no DC=
O
interface=2E

Reproduced on Linux with a DCO client using --persist-tun:
=

  (echo 'signal SIGUSR1'; sleep 0=2E5; echo status; sleep 3) | nc 127=2E0=
=2E0=2E1 7505

segfaults in dco_get_peer_stats() during the restart pause=
=2E

Gerrit change 2201 makes print_status() answer even when
dco_get_peer_=
stats() fails; together with this change, "status" gets
a reply during a re=
connect instead of hanging or crashing=2E

Related: https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2201
Change-Id: I2088345f10a630241fbddde68336ea7c1f7b44=
9d
Signed-off-by: Antonio Quartulli <antonio@mandelbit=2Ecom>
Acked-by: Lev=
 Stipakov <lstipakov@gmail=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2204
Message-Id: <20261119130832=2E20797-1-gert@greenie=2Emuc=
=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourcefo=
rge=2Enet/msg41681=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M src/openvpn/dco_freebsd=2Ec
M src/openvpn/dco_linux=2Ec
M src/=
openvpn/dco_win=2Ec
3 files changed, 9 insertions(+), 3 deletions(-)




di=
ff --git a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index =
11b8dff=2E=2E6701d21 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/ope=
nvpn/dco_freebsd=2Ec
@@ -916,7 +916,11 @@
 int
 dco_get_peer_stats(struct c=
ontext *c, const bool raise_sigusr1_on_err)
 {
-    ASSERT(c->c2=2Etls_mult=
i);
+    /* tls_multi is NULL during a restart */
+    if (!c->c2=2Etls_mul=
ti)
+    {
+        return -EINVAL;
+    }
     msg(D_DCO_DEBUG, "%s: peer-=
id %d", __func__, c->c2=2Etls_multi->dco_peer_id);
 
     if (c->c2=2Etls_m=
ulti->dco_peer_id < 0)
diff --git a/src/openvpn/dco_linux=2Ec b/src/openvpn=
/dco_linux=2Ec
index e62308d=2E=2Eb1d191e 100644
--- a/src/openvpn/dco_linu=
x=2Ec
+++ b/src/openvpn/dco_linux=2Ec
@@ -1276,7 +1276,8 @@
 int
 dco_get_p=
eer_stats(struct context *c, const bool raise_sigusr1_on_err)
 {
-    if (!=
c->c1=2Etuntap || c->c1=2Etuntap->dco=2Eifindex =3D=3D 0)
+    /* tls_multi=
 is NULL during a restart, while a persisted tun is still around */
+    if=
 (!c->c1=2Etuntap || c->c1=2Etuntap->dco=2Eifindex =3D=3D 0 || !c->c2=2Etls=
_multi)
     {
         return -1;
     }
diff --git a/src/openvpn/dco_win=
=2Ec b/src/openvpn/dco_win=2Ec
index 6074552=2E=2E8a896e8 100644
--- a/src/=
openvpn/dco_win=2Ec
+++ b/src/openvpn/dco_win=2Ec
@@ -898,7 +898,8 @@
 {
  =
   const struct tuntap *tt =3D c->c1=2Etuntap;
 
-    if (!tuntap_defined(t=
t))
+    /* tls_multi is NULL during a restart, while a persisted tun is st=
ill around */
+    if (!tuntap_defined(tt) || !c->c2=2Etls_multi)
     {
  =
       return -1;
     }

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2204?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: I2088345f10a630241fbddde68336ea7c1f7b449d
Gerrit-Change-Number: 2204
G=
errit-PatchSet: 2
Gerrit-Owner: Antonio Quartulli <antonio@mandelbit=2Ecom>=

Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer=
: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-CC: Tommaso Bailetti <bailett=
i=2Etommaso@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>

--IuwkD6YhAVI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2204?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">dco: don&#39;t access tls_multi in=
 dco_get_peer_stats() during a restart<br><br>On a restart init_instance() =
registers the management callbacks before<br>the restart pause, while c2=2E=
tls_multi is still NULL: close_instance()<br>freed it and do_init_crypto_tl=
s() has not created the new one yet=2E<br>A management &quot;status&quot; c=
ommand during the pause therefore calls<br>dco_get_peer_stats() without a t=
ls_multi=2E<br><br>With --persist-tun the DCO interface survives the restar=
t, so the Linux<br>and Windows implementations get past their interface che=
cks and<br>dereference the NULL tls_multi; FreeBSD hits ASSERT(c-&gt;c2=2Et=
ls_multi)<br>even without --persist-tun=2E Either way openvpn dies=2E<br><b=
r>Return an error when there is no tls_multi, as when there is no DCO<br>in=
terface=2E<br><br>Reproduced on Linux with a DCO client using --persist-tun=
:<br><br>  (echo &#39;signal SIGUSR1&#39;; sleep 0=2E5; echo status; sleep =
3) | nc 127=2E0=2E0=2E1 7505<br><br>segfaults in dco_get_peer_stats() durin=
g the restart pause=2E<br><br>Gerrit change 2201 makes print_status() answe=
r even when<br>dco_get_peer_stats() fails; together with this change, &quot=
;status&quot; gets<br>a reply during a reconnect instead of hanging or cras=
hing=2E<br><br>Related: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2201<br>=
Change-Id: I2088345f10a630241fbddde68336ea7c1f7b449d<br>Signed-off-by: Anto=
nio Quartulli &lt;antonio@mandelbit=2Ecom&gt;<br>Acked-by: Lev Stipakov &lt=
;lstipakov@gmail=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2204<br>Message-Id: &lt;20261119130832=2E20797-1-gert@greenie=2Em=
uc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2E=
sourceforge=2Enet/msg41681=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@g=
reenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/dco_freebsd=2Ec<br>M src/open=
vpn/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec<br>3 files changed, 9 insert=
ions(+), 3 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/dco_freeb=
sd=2Ec b/src/openvpn/dco_freebsd=2Ec</span><br><span>index 11b8dff=2E=2E670=
1d21 100644</span><br><span>--- a/src/openvpn/dco_freebsd=2Ec</span><br><sp=
an>+++ b/src/openvpn/dco_freebsd=2Ec</span><br><span>@@ -916,7 +916,11 @@</=
span><br><span> int</span><br><span> dco_get_peer_stats(struct context *c, =
const bool raise_sigusr1_on_err)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    ASSERT(c-&gt;c2=2Etls_multi);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* tls_multi is NULL duri=
ng a restart */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (!c-&gt;c2=2Etls_multi)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 return -EINVAL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 }</span><br><span>     msg(D_DCO_DEBUG, &quot;%s: peer-id %d&quot;, __func=
__, c-&gt;c2=2Etls_multi-&gt;dco_peer_id);</span><br><span> </span><br><spa=
n>     if (c-&gt;c2=2Etls_multi-&gt;dco_peer_id &lt; 0)</span><br><span>dif=
f --git a/src/openvpn/dco_linux=2Ec b/src/openvpn/dco_linux=2Ec</span><br><=
span>index e62308d=2E=2Eb1d191e 100644</span><br><span>--- a/src/openvpn/dc=
o_linux=2Ec</span><br><span>+++ b/src/openvpn/dco_linux=2Ec</span><br><span=
>@@ -1276,7 +1276,8 @@</span><br><span> int</span><br><span> dco_get_peer_s=
tats(struct context *c, const bool raise_sigusr1_on_err)</span><br><span> {=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (!c-&gt;c1=2Et=
untap || c-&gt;c1=2Etuntap-&gt;dco=2Eifindex =3D=3D 0)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    /* tls_multi is NULL during a restar=
t, while a persisted tun is still around */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    if (!c-&gt;c1=2Etuntap || c-&gt;c1=2Etuntap-&gt=
;dco=2Eifindex =3D=3D 0 || !c-&gt;c2=2Etls_multi)</span><br><span>     {</s=
pan><br><span>         return -1;</span><br><span>     }</span><br><span>di=
ff --git a/src/openvpn/dco_win=2Ec b/src/openvpn/dco_win=2Ec</span><br><spa=
n>index 6074552=2E=2E8a896e8 100644</span><br><span>--- a/src/openvpn/dco_w=
in=2Ec</span><br><span>+++ b/src/openvpn/dco_win=2Ec</span><br><span>@@ -89=
8,7 +898,8 @@</span><br><span> {</span><br><span>     const struct tuntap *=
tt =3D c-&gt;c1=2Etuntap;</span><br><span> </span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    if (!tuntap_defined(tt))</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    /* tls_multi is NULL during a restart, w=
hile a persisted tun is still around */</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    if (!tuntap_defined(tt) || !c-&gt;c2=2Etls_multi)</=
span><br><span>     {</span><br><span>         return -1;</span><br><span> =
    }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2204?usp=3Demail">change 2204</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2204?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: =
openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Id: I2088345f10a630241fbddde68336e=
a7c1f7b449d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2204 =
</div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D=
"display:none"> Gerrit-Owner: Antonio Quartulli &lt;antonio@mandelbit=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: Tommaso Bailetti &lt;bailetti=2Etommaso@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--IuwkD6YhAVI=--


--===============5227829893215566417==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5227829893215566417==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5227829893215566417==--

