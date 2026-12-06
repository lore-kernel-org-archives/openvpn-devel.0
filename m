Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26AE606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 15:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TjNgRRe1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kr+FDZay;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WrOmcV5T;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TdFv7VWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cJQMB7fi28OV0lgy63QpYWQ8FpaWWCvxYk28/+V9tq4=; b=TjNgRRe1aiM6WsvskgrJ3DUrIi
	cf/3eFYRAHxSL/vQbNgeSqJVk49VJWaIsumVyCRjdZGkGZHeREeasJIFTEfEDLPAXO6lD/LUlFQFd
	KwfAD/Dw24alDKfJQC9poM/i44fFoLso7/fRalDczKiE6xX8kkuEe5yvzQO8QPtchsXw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaEO7-000000004Oe-1V10;
	Sun, 06 Dec 2026 15:42:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaEO4-000000004OP-3RKr
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:42:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Da5hs+URIshaOL07ri06DyGORgZKAUSR+ri5R5Ih6Us=; b=kr+FDZayIeawNZ5pg+m7efGsaB
 gXBBIea+RRFD0m9n31wB+amP77H0gKoutAa9yVcV7+E5EAPHdcJYyaB2dQk/XbmcTozlUVNCO80AI
 BBqMBtSoYZyA2Z7FVym4r/YrEIBBVUD2qsb0taRh4QQ90Z1b+nmIeT/yOP49DW36sF/8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Da5hs+URIshaOL07ri06DyGORgZKAUSR+ri5R5Ih6Us=; b=WrOmcV5T1seRArQW7nrsqXhZUO
 upM+36q+9jFndufCp3+YdSFzzAO6W35z/9neyQmfx82Zccns/DAXEfsCrOqQIurcqoaW8hiTBMWDl
 Nuwbjhz7vYRzRkgdmrFnWEVvYV/Yt3SGvCMBsaafJ6vUMyBY22DFq7kwFPYcafM6KW7g=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaEO3-000000008Or-3ceg for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 15:42:52 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb606491faso13962575e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 07:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796571765; x=1797176565; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Da5hs+URIshaOL07ri06DyGORgZKAUSR+ri5R5Ih6Us=;
 b=TdFv7VWy2Bj786HlGKVBsRYY2ogoB0TM7I3bMsujUxCqS7K3hRA5wJQ5Fuo8ayOKo9
 iSS56Mlgf/IW6YCu7RE+JJAVa3PVh7cUAHVhnuL3OnqlXaqAOJK3VaOf63sXqqJ/NVQ2
 Yi3mN4oJJDntzieCUywf1XqvYu/Ge2/Mk/gfqpiIRSRkUyAZU600o2L9Bw0xCfOGQBMk
 m1Lq/SmATUPht/AmKinQWo2WyIt+mTqnTTAzihhQn0DnSVfERoKNcMO/97DN09oXNDxx
 oiNPbKk6t4iGGdsruzw+h7lbcBXw6NNPnaIQyUBcBAG2zVaPU2AYkmrzii20uSrXFmTi
 HSvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796571765; x=1797176565;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Da5hs+URIshaOL07ri06DyGORgZKAUSR+ri5R5Ih6Us=;
 b=mAgHm5Uj1RCFaFSM4LwYNVjza1phqozqARUsXVw0JCK7+I7CJA+Y+rFXbXVa3TeT1D
 gZPSJCtz4ezmINdPYPIKxrnrIe2FViFpSV+j77qe1APD16qA/v3X67PVUiCNEBfxcpbu
 q2QUW4XKjruNkNKyum2XqCFITfPvpXr1oYdXWGxuYyQOzknvRvjqpePfC7WaPKC73/Hs
 vfhhkP0xackgZp6mS9BwxiOvPMICZO48/MsoAsk4fv+963clF3qe4J/8cZcO0dD6ny32
 KI6VVkKK/1W0RYgEa9+pz1jVv2XNnHG5/9LkiXp8ujjeJV7ks1hP/ehb9GCl5Q/6ORnk
 VbAA==
X-Forwarded-Encrypted: i=1;
 AL+hErE0GvlPeyJ60b4R5c9aJBf2JtSPqkIqtyA4hm0YurHxAisPdTjU/CO33SW7ZZwNIvjPsEd4yA3dTTBzFZVA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8tWzRAmaME2Wrn0V2G8uYUPEWa48S3n1QcpeqPaJADUIpmnArI
 mpP5pgADY5tcs8pCNtSyYmA5zRf4OM6I4gDU5ZkRSHJuF1/DT09WUpdCA1/9PHt5FbUBeSBeLEF
 62tAKQnjkugjOeVKKREP4abrRh60OpR0wuucEAwnLyIenm3M0N4i4dLW3I+R67LxGd6CG
X-Gm-Gg: AZFdTZcra00fYg4+DMwkjeBcyXpAOOo0+klQ/gvX7jlSqe0csIWbbywqu67FK1U7PUf
 3VgInKImTTrMX5xLqlKmFT35DZ3l/hbZwMRY5ea2SttHAKvTpp9/r7/+7W0PlYbqUmWQB43z37A
 DbLFApFGPX3N5RkLrhdi41ldYqWDioMnlD10wmi9etm/YWdgbRqmVGTfe5D4ggJD3noAXg2ZZf3
 4oIjl1N082TvYZjkyxYTsXVuTB09QOo5xpLRqzg8ReeO25lmdTFxKfzI2P/ZCZ7MqYBm6pSzpAr
 G+jYp8jt44ZMfayNfZAoaeRQFHKseZ60ljCfp+ivloai1gDbjw5KgqJoGLn44EtYwajcV0ICFv3
 wDHg2MDb+ByVqY+Yl4EIj7UJt3cAL0Hj3pBTF8Hp6o7WzVO6fMJfVHYYuk0jJ2k0xoS8zInpOBZ
 0WCNsboeMaXaLkm6Kmirv3jj/orUlSldMiGarCRmYLvFAAuOl1W+CamefFHi3GP10d9SVYHO3c9
 7VPwRUgMH/42L6yBt6sa/fOHRM3afd56AlbQvwhP24jPhJ249ScIX/HtRdkk8yoYErKV8VwdzSM
 hf/9dkmLRQl9Ky7M/XrfWjH+gq4N7CsiiMCvJIlaE5dMY3oyhyy7XPygz6h6WiNf4DoEPdiTCn0
 JIhV/5COG0D9f4zHEEiryPfWV9tIvY95GRNyCRUmpWnVLTDkpZU9mWs9G/yLerWT3xGoaET/jne
 DBAuMHGW7sOUsi+Q==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id
 5b1f17b1804b1-4bbeb8bd481mr169541945e9.7.1796571764945; 
 Sun, 06 Dec 2026 07:42:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf168b1fcsm95727895e9.0.2026.12.06.07.42.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 07:42:44 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 15:42:44 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I10326c787cd8149e7617279e45166073d66b9101
X-Gerrit-Change-Number: 1897
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1897?usp=email>
X-Gerrit-Commit: c601e77fd696b97b9d6c13d85ae739409ca6bdf9
In-Reply-To: <gerrit.1788477047000.I10326c787cd8149e7617279e45166073d66b9101@gerrit.openvpn.net>
References: <gerrit.1788477047000.I10326c787cd8149e7617279e45166073d66b9101@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg4NDc3MDQ3MDAwLkkxMDMyNmM3ODdjZDgxNDllNzYxNzI3OWU0NTE2NjA3M2Q2NmI5MTAxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7a5339ead845330235bb75fd3427bf33862b9fbb-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xaEO3-000000008Or-3ceg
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7856961130600743026=="
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7856961130600743026==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fIujwo2/FEg="; charset=UTF-8

--fIujwo2/FEg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1897?usp=3Demail )

Change subject: dco_freebsd: close DCO fds =
when closing the tun device
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

dco_freebsd: close DCO fds when closing the tun device

On=
 FreeBSD close_tun_dco() is never called: its only call site lives in
the L=
inux close_tun(), behind a TARGET_FREEBSD guard that can never be
true ther=
e=2E As a result the DCO control socket and notification pipe
leak every ti=
me the tun device is closed (e=2Eg=2E on restart without
--persist-tun)=2E
=

Call close_tun_dco() from the FreeBSD close_tun() as well=2E Since that
fu=
nction already destroys the interface via "ifconfig destroy" (and
keeps it =
when persistent_if is set), reduce close_tun_dco() to closing
the fds and d=
rop the now unused remove_interface()=2E

While at it, remove the dead TARG=
ET_FREEBSD guard from the Linux
close_tun()=2E

Change-Id: I10326c787cd8149=
e7617279e45166073d66b9101
Signed-off-by: Antonio Quartulli <antonio@mandelb=
it=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1897
Message-Id: <20261203142630=2E=
1244-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openv=
pn-devel@lists=2Esourceforge=2Enet/msg42417=2Ehtml
Signed-off-by: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/dco_freebsd=2Ec
M src/openv=
pn/tun=2Ec
2 files changed, 6 insertions(+), 23 deletions(-)




diff --git=
 a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec
index b85b32c=
=2E=2Efefae8b 100644
--- a/src/openvpn/dco_freebsd=2Ec
+++ b/src/openvpn/dc=
o_freebsd=2Ec
@@ -306,26 +306,6 @@
     return 0;
 }
 
-static int
-remove_=
interface(struct tuntap *tt)
-{
-    int ret;
-    struct ifreq ifr;
-
-   =
 CLEAR(ifr);
-    snprintf(ifr=2Eifr_name, IFNAMSIZ, "%s", tt->dco=2Eifname=
);
-
-    ret =3D ioctl(tt->dco=2Efd, SIOCIFDESTROY, &ifr);
-    if (ret)
-=
    {
-        msg(M_ERR, "Failed to remove interface %s", ifr=2Eifr_name);=

-    }
-
-    tt->dco=2Eifname[0] =3D 0;
-
-    return ret;
-}
-
 int
 ope=
n_tun_dco(struct tuntap *tt, openvpn_net_ctx_t *ctx, const char *dev)
 {
@@=
 -348,7 +328,7 @@
 void
 close_tun_dco(struct tuntap *tt, openvpn_net_ctx_t=
 *ctx)
 {
-    remove_interface(tt);
+    /* the interface itself is destro=
yed by close_tun() via ifconfig */
     close_fd(&tt->dco);
 }
 
diff --git=
 a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index 074fe20=2E=2E904f3b5 100=
644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -2276,12 +2276,1=
0 @@
 {
     ASSERT(tt);
 
-#if defined(TARGET_LINUX) || defined(TARGET_FRE=
EBSD)
     if (tun_dco_enabled(tt))
     {
         close_tun_dco(tt, ctx);=

     }
-#endif
     close_tun_generic(tt);
     free(tt);
 }
@@ -2870,6 +2=
868,11 @@
 {
     ASSERT(tt);
 
+    if (tun_dco_enabled(tt))
+    {
+     =
   close_tun_dco(tt, ctx);
+    }
+
     if (tt->persistent_if) /* keep pre=
-existing if around */
     {
         close_tun_generic(tt);

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1897?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvp=
n
Gerrit-Branch: master
Gerrit-Change-Id: I10326c787cd8149e7617279e45166073=
d66b9101
Gerrit-Change-Number: 1897
Gerrit-PatchSet: 3
Gerrit-Owner: Antoni=
o Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=


--fIujwo2/FEg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1897?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">dco_freebsd: close DCO fds when cl=
osing the tun device<br><br>On FreeBSD close_tun_dco() is never called: its=
 only call site lives in<br>the Linux close_tun(), behind a TARGET_FREEBSD =
guard that can never be<br>true there=2E As a result the DCO control socket=
 and notification pipe<br>leak every time the tun device is closed (e=2Eg=
=2E on restart without<br>--persist-tun)=2E<br><br>Call close_tun_dco() fro=
m the FreeBSD close_tun() as well=2E Since that<br>function already destroy=
s the interface via &quot;ifconfig destroy&quot; (and<br>keeps it when pers=
istent_if is set), reduce close_tun_dco() to closing<br>the fds and drop th=
e now unused remove_interface()=2E<br><br>While at it, remove the dead TARG=
ET_FREEBSD guard from the Linux<br>close_tun()=2E<br><br>Change-Id: I10326c=
787cd8149e7617279e45166073d66b9101<br>Signed-off-by: Antonio Quartulli &lt;=
antonio@mandelbit=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1897<=
br>Message-Id: &lt;20261203142630=2E1244-1-gert@greenie=2Emuc=2Ede&gt;<br>U=
RL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Ene=
t/msg42417=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ed=
e&gt;<br>---<br>M src/openvpn/dco_freebsd=2Ec<br>M src/openvpn/tun=2Ec<br>2=
 files changed, 6 insertions(+), 23 deletions(-)<br><br></pre>
<pre style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --=
git a/src/openvpn/dco_freebsd=2Ec b/src/openvpn/dco_freebsd=2Ec</span><br><=
span>index b85b32c=2E=2Efefae8b 100644</span><br><span>--- a/src/openvpn/dc=
o_freebsd=2Ec</span><br><span>+++ b/src/openvpn/dco_freebsd=2Ec</span><br><=
span>@@ -306,26 +306,6 @@</span><br><span>     return 0;</span><br><span> }=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-sta=
tic int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-remove_interfa=
ce(struct tuntap *tt)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int ret;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    struct ifreq ifr;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    CLEAR(ifr);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    snprintf(ifr=2Eifr_name, IFNAMSIZ, &quot;%s&quot;, t=
t-&gt;dco=2Eifname);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ret =3D ioctl(tt-&=
gt;dco=2Efd, SIOCIFDESTROY, &amp;ifr);</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    if (ret)</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
msg(M_ERR, &quot;Failed to remove interface %s&quot;, ifr=2Eifr_name);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    tt-&gt;dco=2Eifname[0] =3D 0;</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    return ret;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> int</=
span><br><span> open_tun_dco(struct tuntap *tt, openvpn_net_ctx_t *ctx, con=
st char *dev)</span><br><span> {</span><br><span>@@ -348,7 +328,7 @@</span>=
<br><span> void</span><br><span> close_tun_dco(struct tuntap *tt, openvpn_n=
et_ctx_t *ctx)</span><br><span> {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    remove_interface(tt);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* the interface itself is destroyed by close_tun() v=
ia ifconfig */</span><br><span>     close_fd(&amp;tt-&gt;dco);</span><br><s=
pan> }</span><br><span> </span><br><span>diff --git a/src/openvpn/tun=2Ec b=
/src/openvpn/tun=2Ec</span><br><span>index 074fe20=2E=2E904f3b5 100644</spa=
n><br><span>--- a/src/openvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=
=2Ec</span><br><span>@@ -2276,12 +2276,10 @@</span><br><span> {</span><br><=
span>     ASSERT(tt);</span><br><span> </span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#if defined(TARGET_LINUX) || defined(TARGET_FREEBSD)</spa=
n><br><span>     if (tun_dco_enabled(tt))</span><br><span>     {</span><br>=
<span>         close_tun_dco(tt, ctx);</span><br><span>     }</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#endif</span><br><span>     close_t=
un_generic(tt);</span><br><span>     free(tt);</span><br><span> }</span><br=
><span>@@ -2870,6 +2868,11 @@</span><br><span> {</span><br><span>     ASSER=
T(tt);</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    if (tun_dco_enabled(tt))</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        close_tun_dco(tt, ctx);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span>     if (tt-&gt;persistent_if) /* keep pre-existing if aroun=
d */</span><br><span>     {</span><br><span>         close_tun_generic(tt);=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1897?usp=3Demail">change 1897</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1897?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I10326c787cd8149e7617279e45166073d66=
b9101 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1897 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-o=
penvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewe=
r: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"=
display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefor=
ge=2Enet&gt; </div>

</body></html>
--fIujwo2/FEg=--


--===============7856961130600743026==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7856961130600743026==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7856961130600743026==--

