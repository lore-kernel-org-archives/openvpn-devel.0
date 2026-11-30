Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0B1606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Mzjlz+y9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mw3GuqMz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZpxUUAL9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VDMuyP4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A60yB+WjUb3p1HgjhFyqoKYJPEDcrDshBmvCHRKnwB0=; b=Mzjlz+y94/LOVLyzvUFc247YZa
	nmFulAMR/NX0cnUF2je6FEzggSQnm759kpBm02Pu2KdWZXt8JJmT91XD8bZoRDCQqRU5ML9I7gX0s
	o0lGjOTrt8N8/xV5O9h+pK1t+4Rjcd1VjR+IjcnvfNAnzKmajghYNaTgC3wAGaflPmDI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXzNr-000000003lv-1f1G;
	Mon, 30 Nov 2026 11:17:23 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXzNp-000000003lo-2ChC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:17:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HeYCcqwetq4aoSNmwebFRevK52y1DDJZ2y0CkDab+p8=; b=mw3GuqMzAgRrgsQgZ1y9Frl7pS
 Cf0n9/kCroYpbRJUU2A9wpkLW6O3N5ieyOstoCPbS/s+2UxYg1FpK3l/D1+iawAML03P/qGbq+LjV
 bqI5qN3z8zowQocZvC4SUfBigi41Ox+8SoNEoXtkJlVFUkFkPP9iYw5Iroh3LI61xwJo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HeYCcqwetq4aoSNmwebFRevK52y1DDJZ2y0CkDab+p8=; b=ZpxUUAL9Rh5D3q0Tkb+NS/hxlV
 pIukF8lEpwM5yB7IHBg0C7SqGI2i4A7Ub5LVi+D5Ttkv3stxTlVbzf3sB3S/DA7zuKFZbHJHMIuS0
 uiI+/uANkWEUFynQaGdF/wo465vYmNdBT0iDPas5jZvGqIseKYWxUnWUHS75+x2QJ+B8=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXzNn-000000001BL-1kiH for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:17:21 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-48e47347279so6277196f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 03:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796037433; x=1796642233; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HeYCcqwetq4aoSNmwebFRevK52y1DDJZ2y0CkDab+p8=;
 b=VDMuyP4ZN1TStIeiuHLvc0GqnAwEvkrOAahcfeg94QGD/NUPllngNUchFoBjLhPDga
 5eQydWhZOoxMQjsi9icSaPy8LVqzMuSSY1F+6KpGYqEqYZXJiP+Ix/FFEA8uQpJu1NDN
 7XK8EnYQx5LQ/vs+N7mA0dhecANscQAPAPwzt6t1N2LUiWlCb9jSK1HEFGiaiBPYSv92
 UjRYOJL8yV0NmFMY8Bar//Eoiub/4TIYlBX9KAKw4J1F5Al5qSM1ycXehL8QC1n35zvP
 BSSZS1qHLwobTZDEO9OYpHrn27B4P6rOII5RPKjxKMrAfxoJ3dOm+gsL+EJhgwzJv27V
 +gLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037433; x=1796642233;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=HeYCcqwetq4aoSNmwebFRevK52y1DDJZ2y0CkDab+p8=;
 b=DooClnSiGImpIszvVn0GihYmeMMn+Mj4/VowHC/qqKQBGYdus7RAYd6QEkZ2+Eg2c/
 94ZlyE9OkMY+j7Mas8hYwJG2W+FgmoY6qHPbDfuGR1nMOzMwvY2huKkqAhg7rOc+zpmD
 MHV3FoTxfB+mm/cZD8E2JHsvl36S9wM9NIRY+BRQXmSJIRD7W1Ci+Z3xfgPaLN6sXCNf
 G/ypSd0qRX07kcZSfGBxkO8i/sB16VegxFc3hxVmKmHiplqXz8yKI+HkVHpsrWiS+INp
 WCONEv3S/Tpdu6yU/nMqgZEpbnRKHBhWNesgFqz6jazlGGpzq690BpKvscAAKaBEvF02
 PfmA==
X-Gm-Message-State: APuU4Z/wR1BPZV93dWhjJ5/gMZTTm8YvuVlK41U6L2CLsoq2vyby9iaB
 aPekd7+4IiQGc3h0RVJNywvoxpwJGUXXrgy1FZVfw8LNtsHhsoc1ymdGp1Emj3P0Sd2ZPKCADSp
 TwwMCEwTSCjqOdJHXEWF6FN/4NJv0igeWaVBWF7xfV94x5/Kaz0kRncmgcSrX9hVEUzC6
X-Gm-Gg: AZFdTZdvFUZHAbfFESIMsy9K5124yCcVQyLGCx2xwyHq4sZeGU7FNvbYvGZwbFmJCY1
 hYdSNSrNEOtB3IDku/DVka8RWBQV9GbJ0Q8qOrIOiaYsZDyZloMrtk3ykSKVLBDuxgDV9x7Cd+n
 ALp5N3VG5OuWVtF1vH6AxqDBaQyxDMLLCk+++/2x/xlK7Dpk6Vkz8Z7vQZ/QIXLmofcjNPrYWGS
 06mZH63d/U/W6l8Dx+7AN0NSRjhT4yQ5MglYVJAUPlv0+rNVufezS5Fa2S4A5CJOOwmTN3Yuugn
 crbsubkU+9cbcTG8bYDW26uxWpiVpZfOjYkPQ8m+lOtLGsRcrpQXUkNaNU/GB+hP5+b2xH34x6F
 j4jCmCHA6pQ08zDELTiCQAckLr44z2x4HGHA1nALi2reiuOAwOxmuujctVvCcYXpFljwq0QbSbZ
 s7roBKX9gVkwrnYWtIWLBJwmlDS3jG74NY92mtMrZfXYJK4Z8+2F0mMStcvyFyXG7IIApgcpyIV
 Sxa+JAGp6Ix7vDROBtIYEsX9JJeqfME/EAW2BFwthHwa8p7vBhcq0Zt//sFEJ/JJjri+vW83zb7
 k1vvOLZIEpRQ3cFKH2fJ2ArhkkuGM8GMApSJyhetk41/6T0JINAZBMsIB71Zd8cUpSqYqqq2lSt
 58kxycR4pBRDiAZ1/jlx0k/jna2Suh+SR/h9Ysz+5BV5BvziTl2jFHF7IsOHCmRIA3SZUR0YrWB
 tWp3vFUDCW46ceo/QY
X-Received: by 2002:adf:e197:0:b0:48e:7a41:d78e with SMTP id
 ffacd0b85a97d-4abb36787bamr57277509f8f.19.1796037432497; 
 Mon, 30 Nov 2026 03:17:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680355sm52719645f8f.27.2026.11.30.03.17.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:17:12 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 11:17:10 +0000
To: Lev Stipakov <lstipakov@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I2088345f10a630241fbddde68336ea7c1f7b449d
X-Gerrit-Change-Number: 2204
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2204?usp=email>
X-Gerrit-Commit: 0285bec5a0956f41559ba5434d0baf91d6975db9
In-Reply-To: <gerrit.1794861212000.I2088345f10a630241fbddde68336ea7c1f7b449d@gerrit.openvpn.net>
References: <gerrit.1794861212000.I2088345f10a630241fbddde68336ea7c1f7b449d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0ODYxMjEyMDAwLkkyMDg4MzQ1ZjEwYTYzMDI0MWZiZGRkZTY4MzM2ZWE3YzFmN2I0NDlkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2d9628413cd0b5d20ef5f20445d5399e080d9ca0-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXzNn-000000001BL-1kiH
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
 Tommaso Bailetti <bailetti.tommaso@gmail.com>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5138242141358461260=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5138242141358461260==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="cbnptwn4wb0="; charset=UTF-8

--cbnptwn4wb0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Antonio Quartulli=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
204?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by Lev Stipakov


Change subject: dco: don't access tls_multi =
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


  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/2204/2

d=
iff --git a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index=
 11b8dff=2E=2E6701d21 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/op=
envpn/dco_freebsd=2Ec
@@ -916,7 +916,11 @@
 int
 dco_get_peer_stats(struct =
context *c, const bool raise_sigusr1_on_err)
 {
-    ASSERT(c->c2=2Etls_mul=
ti);
+    /* tls_multi is NULL during a restart */
+    if (!c->c2=2Etls_mu=
lti)
+    {
+        return -EINVAL;
+    }
     msg(D_DCO_DEBUG, "%s: peer=
-id %d", __func__, c->c2=2Etls_multi->dco_peer_id);
 
     if (c->c2=2Etls_=
multi->dco_peer_id < 0)
diff --git a/src/openvpn/dco_linux=2Ec b/src/openvp=
n/dco_linux=2Ec
index e62308d=2E=2Eb1d191e 100644
--- a/src/openvpn/dco_lin=
ux=2Ec
+++ b/src/openvpn/dco_linux=2Ec
@@ -1276,7 +1276,8 @@
 int
 dco_get_=
peer_stats(struct context *c, const bool raise_sigusr1_on_err)
 {
-    if (=
!c->c1=2Etuntap || c->c1=2Etuntap->dco=2Eifindex =3D=3D 0)
+    /* tls_mult=
i is NULL during a restart, while a persisted tun is still around */
+    i=
f (!c->c1=2Etuntap || c->c1=2Etuntap->dco=2Eifindex =3D=3D 0 || !c->c2=2Etl=
s_multi)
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
ageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-C=
hange-Id: I2088345f10a630241fbddde68336ea7c1f7b449d
Gerrit-Change-Number: 2=
204
Gerrit-PatchSet: 2
Gerrit-Owner: Antonio Quartulli <antonio@mandelbit=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-CC: Tommaso Bailetti <=
bailetti=2Etommaso@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>

--cbnptwn4wb0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Anto=
nio Quartulli=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2204?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by Lev Stipakov</p><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">dco: d=
on&#39;t access tls_multi in dco_get_peer_stats() during a restart<br><br>O=
n a restart init_instance() registers the management callbacks before<br>th=
e restart pause, while c2=2Etls_multi is still NULL: close_instance()<br>fr=
eed it and do_init_crypto_tls() has not created the new one yet=2E<br>A man=
agement &quot;status&quot; command during the pause therefore calls<br>dco_=
get_peer_stats() without a tls_multi=2E<br><br>With --persist-tun the DCO i=
nterface survives the restart, so the Linux<br>and Windows implementations =
get past their interface checks and<br>dereference the NULL tls_multi; Free=
BSD hits ASSERT(c-&gt;c2=2Etls_multi)<br>even without --persist-tun=2E Eith=
er way openvpn dies=2E<br><br>Return an error when there is no tls_multi, a=
s when there is no DCO<br>interface=2E<br><br>Reproduced on Linux with a DC=
O client using --persist-tun:<br><br>  (echo &#39;signal SIGUSR1&#39;; slee=
p 0=2E5; echo status; sleep 3) | nc 127=2E0=2E0=2E1 7505<br><br>segfaults i=
n dco_get_peer_stats() during the restart pause=2E<br><br>Gerrit change 220=
1 makes print_status() answer even when<br>dco_get_peer_stats() fails; toge=
ther with this change, &quot;status&quot; gets<br>a reply during a reconnec=
t instead of hanging or crashing=2E<br><br>Related: https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2201<br>Change-Id: I2088345f10a630241fbddde68336ea7c1f7=
b449d<br>Signed-off-by: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt;<b=
r>Acked-by: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt;<br>Gerrit URL: https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2204<br>Message-Id: &lt;2026111913083=
2=2E20797-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41681=2Ehtml<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/=
dco_freebsd=2Ec<br>M src/openvpn/dco_linux=2Ec<br>M src/openvpn/dco_win=2Ec=
<br>3 files changed, 9 insertions(+), 3 deletions(-)<br><br></pre><pre clas=
s=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/04/22=
04/2</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-=
wrap;"><span>diff --git a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_fre=
ebsd=2Ec</span><br><span>index 11b8dff=2E=2E6701d21 100644</span><br><span>=
--- a/src/openvpn/dco_freebsd=2Ec</span><br><span>+++ b/src/openvpn/dco_fre=
ebsd=2Ec</span><br><span>@@ -916,7 +916,11 @@</span><br><span> int</span><b=
r><span> dco_get_peer_stats(struct context *c, const bool raise_sigusr1_on_=
err)</span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    ASSERT(c-&gt;c2=2Etls_multi);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* tls_multi is NULL during a restart */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (!c-&gt;c2=2Etls_multi)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        return -EINVAL;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span>     msg(D_=
DCO_DEBUG, &quot;%s: peer-id %d&quot;, __func__, c-&gt;c2=2Etls_multi-&gt;d=
co_peer_id);</span><br><span> </span><br><span>     if (c-&gt;c2=2Etls_mult=
i-&gt;dco_peer_id &lt; 0)</span><br><span>diff --git a/src/openvpn/dco_linu=
x=2Ec b/src/openvpn/dco_linux=2Ec</span><br><span>index e62308d=2E=2Eb1d191=
e 100644</span><br><span>--- a/src/openvpn/dco_linux=2Ec</span><br><span>++=
+ b/src/openvpn/dco_linux=2Ec</span><br><span>@@ -1276,7 +1276,8 @@</span><=
br><span> int</span><br><span> dco_get_peer_stats(struct context *c, const =
bool raise_sigusr1_on_err)</span><br><span> {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    if (!c-&gt;c1=2Etuntap || c-&gt;c1=2Etuntap-&gt=
;dco=2Eifindex =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* tls_multi is NULL during a restart, while a persisted tun is st=
ill around */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if=
 (!c-&gt;c1=2Etuntap || c-&gt;c1=2Etuntap-&gt;dco=2Eifindex =3D=3D 0 || !c-=
&gt;c2=2Etls_multi)</span><br><span>     {</span><br><span>         return =
-1;</span><br><span>     }</span><br><span>diff --git a/src/openvpn/dco_win=
=2Ec b/src/openvpn/dco_win=2Ec</span><br><span>index 6074552=2E=2E8a896e8 1=
00644</span><br><span>--- a/src/openvpn/dco_win=2Ec</span><br><span>+++ b/s=
rc/openvpn/dco_win=2Ec</span><br><span>@@ -898,7 +898,8 @@</span><br><span>=
 {</span><br><span>     const struct tuntap *tt =3D c-&gt;c1=2Etuntap;</spa=
n><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (=
!tuntap_defined(tt))</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    /* tls_multi is NULL during a restart, while a persisted tun is still =
around */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!t=
untap_defined(tt) || !c-&gt;c2=2Etls_multi)</span><br><span>     {</span><b=
r><span>         return -1;</span><br><span>     }</span><br></pre><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2204?usp=3D=
email">change 2204</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2204?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </d=
iv>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I2088345f10a630241fbddde68336ea7c1f7b449d </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2204 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Lev Stipakov &lt=
;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: T=
ommaso Bailetti &lt;bailetti=2Etommaso@gmail=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--cbnptwn4wb0=--


--===============5138242141358461260==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5138242141358461260==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5138242141358461260==--

