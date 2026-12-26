Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA845606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 09:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FDdzlbdy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f5mAsklw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VVYqXKrQ;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwg6yb6/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=m4up0/cq8F4j5Iqoa6XIOiU/tXUb6mvkOrEAxiYDUd4=; b=FDdzlbdy9jzM93x+QFq+FBTlLa
	6iXJmhn0Q1WSdsAuGsUYNImFuzRMSw2EE9VfFDMr5RjNNy2DGH/5nTbt8xK6/lADkAZUqKuoFlDB4
	LnyXchtzAnpeHPMkRD6Ypc5Q6i0l0LwD43KVKp7vQg2NPuDsMqonz2WvZadTR16DXyOs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhOSa-000000003Mr-1WPB;
	Sat, 26 Dec 2026 09:53:08 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gofursp@gmail.com>) id 1xhOSY-000000003Mk-334r
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 09:53:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eXAbUvDKCp6cogQpT70vGqa1Pf7zy+Op0Hs5JBGtqFI=; b=f5mAsklwVkUwtsx4+/bvrFlxl3
 9uJ0OrtfOyE/MH6HDWBAWa5RGaDd8oYfKI4WRP0rLZe6EfYhW4Jv3c4MG5y9NgN0bTKgP1WsbPW4T
 VXOeBLtS4ziYM/Xbysdp0o42j90CgMAocXAUIPm/iaEKJUOfRhZwqFli1fHDBQxoaWzU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eXAbUvDKCp6cogQpT70vGqa1Pf7zy+Op0Hs5JBGtqFI=; b=VVYqXKrQCkiyDwUv42nU7L8fOg
 5H16zjxbi8CwZpuyA5h2mUqbElI19CVQoftMxlXCVVnC5apzp2DUMrRQGMixX4ECGMg9A3budaLu4
 EBsF8SKhlycNGwrNlIRRIkMBRJBUGtuUbTgkFiM96vdcRh3RaqKfqhec9Skad1uA06s0=;
Received: from mail-dy1-f169.google.com ([74.125.82.169])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhOSY-000000002JJ-0Z9h for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 09:53:06 +0000
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-387486ad5abso7276791eec.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 01:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798278780; x=1798883580; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eXAbUvDKCp6cogQpT70vGqa1Pf7zy+Op0Hs5JBGtqFI=;
 b=dwg6yb6/C/xu2t4OCHjN1fFn1kjvkXACBL/uK1oLWFEQadeFpDVnJSRDV2HomWHE8f
 ZVsHuZ5P8BbdKGAlSEWyp8EzRZ5AhkyixfmphF0AxGic28fqK/TEOVjVNy8FKR/BnL4z
 Thy0sUOvqHCQ0m0cgOdnSSV6SwX8WAUwpJEJFfBEVz/7uEPHgujD1mnQbzpgy75mAbUQ
 p8PF9D4QGl07nvIiWjkYJnKthABsj+6IinRHO9669DobsLvsb1hn19x/4UbZGCHOzh4v
 4OV1mWaGQPOlWij43F7y0Fk7m+FnGO9KgaHbOx5FRpSiZsygTsheJpWSXgmVv9Plnhr8
 J7CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798278780; x=1798883580;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eXAbUvDKCp6cogQpT70vGqa1Pf7zy+Op0Hs5JBGtqFI=;
 b=EQ1lvUPyPw+Lx920PkqweXVV3Lb0Qwfh2wCuTgcfEyKzxyv5mYqOPObiqx2ZN7fQKk
 BrF9VWGeEqNDwBbGt4Nv1noK3gdDpuZvM6WjXJjWL+zpEYx+QOuqxbfXMtp9sP60Zcm8
 Jou/NsCE0jAbtvcZUy36TSv+RnZyvQ6RogE5GpzhkhBgm5zCjfNnmXqaSbHTglc2/t/n
 lQqNnb97ZU0sFvZj1B0JH/2qrvcS5NqzpjFhz+fdc2cd3pPQJ53eRl4TkMP/itvIoEIg
 ij0qMGd9UgMketkBAkhpWrMVWnHir3SzwWEWd+Jj0SgT0Cx/CL4Gf4BAAvqqK2/yjLhP
 IdSw==
X-Gm-Message-State: AB4q+uFdH5G05PtWvtZnbbLm3GoSJmY2U4kh2ZszglKfQUL9ZQX2nN7H
 abvuRvLC53Q1QEYC1LfhwpA/qJbXBgjJDTolxdS5/IZhUGM19OyZAMV0iq0no7+7w5Q=
X-Gm-Gg: AZFdTZeOeVGney5QQ+IPdjRROVMO8l5mdxf+X/PoCRZ012pn5bmjYfkorFFoVbBr537
 RT/wLOboUDRT+v6HMmBD/dJQyNZpX65PZ41qI1ASb9bvAL2iLrGLVs7wFCV4x/pHHHtoIBURrHJ
 WTd9lQ5m2b7FvzYPqFffnYnGT0DA0oPvQoaIyaU5B5D2vR0u6aAd+UAoC7bn9SMC0WLOHx2lzL3
 BdB7xFOUe95gVddSSgr2C4iC343pD235wmV47VRfSmEdlhnx1pInELipQ/w8mTImvKEJSwfHy2r
 A6m9Yz7W4HqXWfRp0jCjn6gGYQN60/BKA60m4PPuSPCYaOmL9emCPCK4XpcpCJ0CYMI/YKj6Vwi
 nNmvpJ60EqHl3g129q0MizQ+dTv5YKHauJKSwy8wYe1SwomvFmr+anUUptcEKySYHPWIaZDzZPk
 lZEuRXKDgT8E8pgJ1YIyTOxsCnLbog4AUUnccWDjsNlG1Z11tO0elIwjoJo+peL+F4royAM3q6o
 t49AiPEEpkhUQzN6XehBwDconXLHyP4Rqk7Xf6peHqVCenmZvDh7xnVN37MDX2odxLRgQiDt0AJ
 /irIh3kpzkavxfpr7mexwnexMfGDUzdZyabRMZWBGpMqGPllHMxqhejAAuyzQrs=
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38b27880f0dmr19140376eec.31.1798278780336; 
 Sat, 26 Dec 2026 01:53:00 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d153e04ddsm36987310eec.1.2026.12.26.01.52.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 01:53:00 -0800 (PST)
From: gofur <gofursp@gmail.com>
To: openvpn-devel@lists.sourceforge.net
Date: Sat, 26 Dec 2026 16:52:51 +0700
Message-ID: <20261226095252.28429-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhOSY-000000002JJ-0Z9h
Subject: [Openvpn-devel] [PATCH] options: ignore pushed --route-method and
 --bind-dev
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: gert@greenie.muc.de, gofur <gofursp@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two client-local options can currently be set by a server through
PUSH_REPLY, overriding the local configuration: --route-method on
Windows and --bind-dev on Linux.

--route-method is verified against OPT_P_ROUTE_EXTRAS, which is in
pull_permission_mask(), so a pushed "route-method exe" is accepted and
stored in options->route_method. options_postprocess_mutate_invariant()
explicitly guards the local case ("the service adds the routes,
--route-method must not override it", forcing ROUTE_METHOD_SERVICE when
the interactive service channel is in use), but that runs before the
pull, so a pushed value silently replaces ROUTE_METHOD_SERVICE and
routes are then added via route.exe / IPAPI instead of through the
interactive service. On non-Windows the same option is already ignored
when pushed ("ignore when pushed to non-Windows OS"); Windows is the
odd one out.

--bind-dev is verified against OPT_P_SOCKFLAGS, also in
pull_permission_mask(), so a pushed "bind-dev <dev>" is accepted on
Linux and applied to every link socket via SO_BINDTODEVICE in
socket_apply_options(). Which local interface the client socket is
bound to is a local decision; a server moving it can break
connectivity or steer the tunnel onto an interface the user did not
choose. The pushed value also survives SIGUSR1 restarts, because the
options struct is retained and the socket is recreated from
options->bind_dev, so it keeps applying on reconnects until the
process exits.

To be clear about impact: a malicious or compromised server already
controls the routes and DNS it pushes, so this is not a privilege
boundary crossing by itself. What it breaks is the local
administrator's / user's explicit choice of how routes are installed
(including the interactive-service setup, which exists so the
unprivileged client does not add routes itself) and which interface
the client binds to. Both are the kind of local-only setting that
other options already protect by not being in the pull mask; these two
slipped in through the shared OPT_P_ROUTE_EXTRAS / OPT_P_SOCKFLAGS
categories, whose other members (route-gateway, route-delay,
socket-flags) are legitimately pushable, so the categories themselves
cannot simply be dropped from the mask.

Fix: warn and ignore both options when they arrive in pull mode,
using the existing pull_mode flag in add_option(). Local configuration
is unchanged, including error handling for invalid local values. A
pushed invalid value is ignored with the same warning instead of
failing the connection, matching the existing non-Windows
route-method behaviour. Plain --setenv is not affected: it is
OPT_P_GENERAL, already rejected when pushed, and --setenv-safe keeps
its OPENVPN_ prefix.

This is the same class as issue #1210 (pushed compress migrate
clearing a local allow-compression setting), but a different pair of
options and mechanism; that one is about a pushed value weakening a
local security setting, this one about local-only platform settings
being settable by the server at all.

Tested with a small harness replicating the pristine and patched
add_option() branches and permission masks: pushed route-method exe
overrides ROUTE_METHOD_SERVICE before the patch and is ignored with a
warning after; pushed bind-dev is accepted (and overwrites a local
value, and persists across a simulated SIGUSR1 restart) before and
ignored after; local route-method/bind-dev still work, including
errors for invalid local values; pushed route-gateway and
socket-flags are still accepted; pushed setenv is still rejected and
setenv-safe still gets the OPENVPN_ prefix. 21/21 cases. Not tested
with a full server/client setup, and the Windows route-method branch
was verified by source trace plus the harness, not on a Windows
client.

Signed-off-by: gofur triad <gofursp@gmail.com>
---
 src/openvpn/options.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/src/openvpn/options.c b/src/openvpn/options.c
index 68d8062..f0b4bf3 100644
--- a/src/openvpn/options.c
+++ b/src/openvpn/options.c
@@ -4984,7 +4984,14 @@ add_option(struct options *options, char *p[], bool is_inline, const char *file,
     else if (streq(p[0], "bind-dev") && p[1])
     {
         VERIFY_PERMISSION(OPT_P_SOCKFLAGS);
-        if (strlen(p[1]) < IFNAMSIZ)
+        if (pull_mode)
+        {
+            /* which local device to bind to is a local decision, a server
+             * must not be able to move the client socket to another
+             * interface (the value would also survive SIGUSR1 restarts) */
+            msg(M_WARN, "WARNING: ignoring pushed --bind-dev");
+        }
+        else if (strlen(p[1]) < IFNAMSIZ)
         {
             options->bind_dev = p[1];
         }
@@ -6306,7 +6313,14 @@ add_option(struct options *options, char *p[], bool is_inline, const char *file,
     else if (streq(p[0], "route-method") && p[1] && !p[2])
     {
         VERIFY_PERMISSION(OPT_P_ROUTE_EXTRAS);
-        if (streq(p[1], "adaptive"))
+        if (pull_mode)
+        {
+            /* how routes are added locally (in particular via the
+             * interactive service) is a local decision, a server must
+             * not be able to override it */
+            msg(M_WARN, "WARNING: ignoring pushed --route-method");
+        }
+        else if (streq(p[1], "adaptive"))
         {
             options->route_method = ROUTE_METHOD_ADAPTIVE;
         }
-- 
2.53.0.windows.2



_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel
