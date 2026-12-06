Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06114606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DGq3Jal6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=arTei4xJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Yy9mquuy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gnF95vRN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sXUGGZosmz/Ahd2bwoanOwTfVf28ub5kzHiY8XjoqqE=; b=DGq3Jal6RPaRqF+ZRzl6XXQzFy
	fNmxTaqf8hoJSxTrHIbwppxvDo5E3JAD1Fi3c5zAWrAbffkGAYnJLF4VATNoovzhOoFhGRmoIh5u1
	JEuEVxomW1LtskrPvcw8mlqlfaWdVuwjSoL8Wm2ruYZ7fKJvusrIfcySA/97rcqTG5PA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaEO4-000000008BH-2J1y;
	Sun, 06 Dec 2026 15:42:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaEO3-000000008B8-1CNK
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:42:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mvTiKekF0VORN29xuQvI60G38Cu7I4pTFYQj3va8fZU=; b=arTei4xJm1GqQPMWQ61tYyxr6z
 Gy/2mwtZSG6HM9u7OA36oPEXEn0TRvTU5kHVJtxz06wgRbhM/5A0s23l4m457XjlW5MXUIjCARab6
 7LyDAGUnY+qett71YgcEs9Et+QGdc8HH1JnY427uzBtFrVeAYrXPV6iuiwbWA1po8Ig8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=mvTiKekF0VORN29xuQvI60G38Cu7I4pTFYQj3va8fZU=; b=Yy9mquuyO/8/l9UZTUBtteqhvK
 cUC0yrpyhqpaMtcltDf8kMFJDs4VOoWSxXC2YqQrR5EIaTsq5fYRJwY5nRd+ey8WDOQmBXf79AxYL
 prXsQzFx8DG9gx9Fpk3QP80tKwMkr+Ckxmk8RgRuxqYlu9EbZ25rjHayLYsQQx+ApU6w=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaEO2-000000006UI-0hdv for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:42:51 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1566778f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 07:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796571763; x=1797176563; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mvTiKekF0VORN29xuQvI60G38Cu7I4pTFYQj3va8fZU=;
 b=gnF95vRNIfx0O169V4aMCNgEkhNlz66nnJmYOZ713tQryqmji1ft5rYqX1/DRlN9FW
 xM+SGPuHGmzZfUW9bPgZpYJirbwMdHbETDeImdMcflvPPZ+KEXxHCfx+wbgSkqUM0O2A
 haY1nsqKT3Wfj81pgzSbiLtftQM8TyuOy16O1KLDHvopvoQnOveZN1sX2YVvVd4JkN7v
 preLvvyddyXClzAmY8rnvp8fGgycgHlYk72G44EypydsOtBtDHoVprRdbgpQY38g4Rl1
 ePLyiZ+5KQsiquxLJ9s4AoUQVgfxD+hYo0jSB/5oma/MFQNmGsCHFbRwZPe/hUSqsbu0
 zt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796571763; x=1797176563;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mvTiKekF0VORN29xuQvI60G38Cu7I4pTFYQj3va8fZU=;
 b=O9eKDuK8aDfBgJ1WJvqtJtrZXzjtXC94n3j3nT+l7Ac4/qaYrFnwtYFZ9IAQhvytOM
 iMi6zpx9L4VcgxJUrav4Er5zH4C/ma6nt/Hv11DTU5Il2lZ609oOAnQ4ktLnEpOnJ5uf
 73F+D9vS1bnkDWSUhfHi+dz4neAUQMHQD1k67y03isERjDtoA2DkefVtlJHOfvWlA06F
 X958ZLG+FT97MkMNB2VMWL75aXkVbn935dPx/0sbS/lzYSeW33Zv8MG1qhyM6pr7M6ey
 U+zQRTS3W2HmeTsgYJyUAWID7/GIAahNZixlKa4egdYy/GSWcGCRmWygoYToIK9oBXgs
 Sshg==
X-Gm-Message-State: AB4q+uGfWLPqs7e6F/sZSgtsxntLr8iS5NgtQ8aym3mzanmfrJpo0YxB
 GJJL2M5+QPMsCysQyl5DWJSQULBVDsbt+kdpE4rs6cue8Z+osSLps4Tm5tMFWEt+xgo1HbGs44m
 8CdJDy26WPCJMUVaAWlXkkPeMSFZrPt9euKjAHHZFRbVTJkIz7N5gq0Hsdxv375akwLJONRwlz6
 NqroQXHw==
X-Gm-Gg: AZFdTZeU3+Qpc0NLOY3SOOb31lXfcLenS0g7F6oy+kS0L46s47TieV1zBMOArnuAq09
 qVoVN6RH7+Xa0UBjXUYZ4HmeY0XGkdiSaYw3iCsSD8mJ5LfwMFfIM5ssC4BMZBHKPERAn7RKGAk
 DXRDUZ3wYsZNTIYm1+YbFktx6P7gFknQvUScig0/JFeEBcthLXbqkPT85G5msL2Am9H+UL1YgSW
 ++PQuYHBEtg/F8gT/FsKpv+B+kUbSLP4ma/wcWivmj6V4KTfQesjjhAT2T+pG8J7OdgOCkm1yJu
 VgaHgDh966745NCSSh7AODyDD4RaXpoZkfUBiioHP2l3rgE+Zz1zzXul2ExCtFS3bR4R1GT4nDJ
 yj1SsZP6iUD7D2rL/1K5VrtJbed3G+lF4sSUtC4E9OUf0FjlVKpkvkNiHO2qkAWvrfctOdnlC04
 B3jx3fLJf22i5wn1fLXGq5BGmtEAHM5r6GgoGE7umXZVZP+GpXyRwcMADTM0GpEieni5Pz0Tsaj
 rOWp54Ia/QdBXyPMDWWqm4rGtgtgbFOjrKRgrHjbNvdiptSuaolemqghiSQliGqUezTb+vG/J6a
 tfC6FMnLoAekGpleHAwS5YPL4CmRwWjWo8ZgWic/WjxHed2fRMyvcTW3HGHfZXP5LAHO1buJ+xz
 ZdR29yBcJ0sWBaZv+gEjl6v1L+vtDWaw4+d522o6zqgI5IfYfWUrCRtXoW7tTDB2jno01+NuC40
 EFOrPGz9xwCZeZug==
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id
 ffacd0b85a97d-4d1ea3be884mr17994799f8f.31.1796571763373; 
 Sun, 06 Dec 2026 07:42:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm17519427f8f.49.2026.12.06.07.42.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 07:42:43 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 15:42:42 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I10326c787cd8149e7617279e45166073d66b9101
X-Gerrit-Change-Number: 1897
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1897?usp=email>
X-Gerrit-Commit: c601e77fd696b97b9d6c13d85ae739409ca6bdf9
In-Reply-To: <gerrit.1788477047000.I10326c787cd8149e7617279e45166073d66b9101@gerrit.openvpn.net>
References: <gerrit.1788477047000.I10326c787cd8149e7617279e45166073d66b9101@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg4NDc3MDQ3MDAwLkkxMDMyNmM3ODdjZDgxNDllNzYxNzI3OWU0NTE2NjA3M2Q2NmI5MTAxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7a5339ead845330235bb75fd3427bf33862b9fbb-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaEO2-000000006UI-0hdv
Subject: [Openvpn-devel] [S] Change in openvpn[master]: dco_freebsd: close
 DCO fds when closing the tun device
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
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2312660028659081798=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2312660028659081798==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Y12Vp3KySs4="; charset=UTF-8

--Y12Vp3KySs4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Antonio Quartulli=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1=
897?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: dco_freebsd: close D=
CO fds when closing the tun device
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

dco_freebsd: close DCO fds when closing the tun devi=
ce

On FreeBSD close_tun_dco() is never called: its only call site lives in=

the Linux close_tun(), behind a TARGET_FREEBSD guard that can never be
tru=
e there=2E As a result the DCO control socket and notification pipe
leak ev=
ery time the tun device is closed (e=2Eg=2E on restart without
--persist-tu=
n)=2E

Call close_tun_dco() from the FreeBSD close_tun() as well=2E Since t=
hat
function already destroys the interface via "ifconfig destroy" (and
kee=
ps it when persistent_if is set), reduce close_tun_dco() to closing
the fds=
 and drop the now unused remove_interface()=2E

While at it, remove the dea=
d TARGET_FREEBSD guard from the Linux
close_tun()=2E

Change-Id: I10326c787=
cd8149e7617279e45166073d66b9101
Signed-off-by: Antonio Quartulli <antonio@m=
andelbit=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit UR=
L: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1897
Message-Id: <20261203142=
630=2E1244-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom=
/openvpn-devel@lists=2Esourceforge=2Enet/msg42417=2Ehtml
Signed-off-by: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/dco_freebsd=2Ec
M src=
/openvpn/tun=2Ec
2 files changed, 6 insertions(+), 23 deletions(-)


  git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/97/1897/3

dif=
f --git a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index b=
85b32c=2E=2Efefae8b 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/open=
vpn/dco_freebsd=2Ec
@@ -306,26 +306,6 @@
     return 0;
 }
 
-static int
-r=
emove_interface(struct tuntap *tt)
-{
-    int ret;
-    struct ifreq ifr;
=
-
-    CLEAR(ifr);
-    snprintf(ifr=2Eifr_name, IFNAMSIZ, "%s", tt->dco=2E=
ifname);
-
-    ret =3D ioctl(tt->dco=2Efd, SIOCIFDESTROY, &ifr);
-    if (=
ret)
-    {
-        msg(M_ERR, "Failed to remove interface %s", ifr=2Eifr_=
name);
-    }
-
-    tt->dco=2Eifname[0] =3D 0;
-
-    return ret;
-}
-
 in=
t
 open_tun_dco(struct tuntap *tt, openvpn_net_ctx_t *ctx, const char *dev)=

 {
@@ -348,7 +328,7 @@
 void
 close_tun_dco(struct tuntap *tt, openvpn_net=
_ctx_t *ctx)
 {
-    remove_interface(tt);
+    /* the interface itself is =
destroyed by close_tun() via ifconfig */
     close_fd(&tt->dco);
 }
 
diff=
 --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 074fe20=2E=2E904f3=
b5 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -2276,12 +=
2276,10 @@
 {
     ASSERT(tt);
 
-#if defined(TARGET_LINUX) || defined(TARG=
ET_FREEBSD)
     if (tun_dco_enabled(tt))
     {
         close_tun_dco(tt,=
 ctx);
     }
-#endif
     close_tun_generic(tt);
     free(tt);
 }
@@ -287=
0,6 +2868,11 @@
 {
     ASSERT(tt);
 
+    if (tun_dco_enabled(tt))
+    {
=
+        close_tun_dco(tt, ctx);
+    }
+
     if (tt->persistent_if) /* ke=
ep pre-existing if around */
     {
         close_tun_generic(tt);

-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1897?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Proj=
ect: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I10326c787cd8149e76172=
79e45166073d66b9101
Gerrit-Change-Number: 1897
Gerrit-PatchSet: 3
Gerrit-Ow=
ner: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schw=
abe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcef=
orge=2Enet>

--Y12Vp3KySs4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Anto=
nio Quartulli=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/1897?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">dco_freebsd: close DCO fds when closing the tun device<br><br>On FreeBS=
D close_tun_dco() is never called: its only call site lives in<br>the Linux=
 close_tun(), behind a TARGET_FREEBSD guard that can never be<br>true there=
=2E As a result the DCO control socket and notification pipe<br>leak every =
time the tun device is closed (e=2Eg=2E on restart without<br>--persist-tun=
)=2E<br><br>Call close_tun_dco() from the FreeBSD close_tun() as well=2E Si=
nce that<br>function already destroys the interface via &quot;ifconfig dest=
roy&quot; (and<br>keeps it when persistent_if is set), reduce close_tun_dco=
() to closing<br>the fds and drop the now unused remove_interface()=2E<br><=
br>While at it, remove the dead TARGET_FREEBSD guard from the Linux<br>clos=
e_tun()=2E<br><br>Change-Id: I10326c787cd8149e7617279e45166073d66b9101<br>S=
igned-off-by: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt;<br>Acked-by=
: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1897<br>Message-Id: &lt;20261203142630=2E124=
4-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/op=
envpn-devel@lists=2Esourceforge=2Enet/msg42417=2Ehtml<br>Signed-off-by: Ger=
t Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/dco_freeb=
sd=2Ec<br>M src/openvpn/tun=2Ec<br>2 files changed, 6 insertions(+), 23 del=
etions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/97/1897/3</pre><pre style=3D"font-family: monosp=
ace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/dco_f=
reebsd=2Ec b/src/openvpn/dco_freebsd=2Ec</span><br><span>index b85b32c=2E=
=2Efefae8b 100644</span><br><span>--- a/src/openvpn/dco_freebsd=2Ec</span><=
br><span>+++ b/src/openvpn/dco_freebsd=2Ec</span><br><span>@@ -306,26 +306,=
6 @@</span><br><span>     return 0;</span><br><span> }</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-static int</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-remove_interface(struct tuntap *tt)=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    int ret;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    struct ifreq ifr;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-    CLEAR(ifr);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  snprintf(ifr=2Eifr_name, IFNAMSIZ, &quot;%s&quot;, tt-&gt;dco=2Eifname);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    ret =3D ioctl(tt-&gt;dco=2Efd, SIOCIFDE=
STROY, &amp;ifr);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
if (ret)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_ERR, &quot;Fail=
ed to remove interface %s&quot;, ifr=2Eifr_name);</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    tt-&g=
t;dco=2Eifname[0] =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return ret;</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> int</span><br><span> open=
_tun_dco(struct tuntap *tt, openvpn_net_ctx_t *ctx, const char *dev)</span>=
<br><span> {</span><br><span>@@ -348,7 +328,7 @@</span><br><span> void</spa=
n><br><span> close_tun_dco(struct tuntap *tt, openvpn_net_ctx_t *ctx)</span=
><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    remo=
ve_interface(tt);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* the interface itself is destroyed by close_tun() via ifconfig */</span=
><br><span>     close_fd(&amp;tt-&gt;dco);</span><br><span> }</span><br><sp=
an> </span><br><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec=
</span><br><span>index 074fe20=2E=2E904f3b5 100644</span><br><span>--- a/sr=
c/openvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><span=
>@@ -2276,12 +2276,10 @@</span><br><span> {</span><br><span>     ASSERT(tt)=
;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#i=
f defined(TARGET_LINUX) || defined(TARGET_FREEBSD)</span><br><span>     if =
(tun_dco_enabled(tt))</span><br><span>     {</span><br><span>         close=
_tun_dco(tt, ctx);</span><br><span>     }</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#endif</span><br><span>     close_tun_generic(tt);</spa=
n><br><span>     free(tt);</span><br><span> }</span><br><span>@@ -2870,6 +2=
868,11 @@</span><br><span> {</span><br><span>     ASSERT(tt);</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (tun_dco=
_enabled(tt))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        close_tun_dc=
o(tt, ctx);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     =
if (tt-&gt;persistent_if) /* keep pre-existing if around */</span><br><span=
>     {</span><br><span>         close_tun_generic(tt);</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1897?u=
sp=3Demail">change 1897</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/1897?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchse=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: I10326c787cd8149e7617279e45166073d66b9101 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 1897 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--Y12Vp3KySs4=--


--===============2312660028659081798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2312660028659081798==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2312660028659081798==--

