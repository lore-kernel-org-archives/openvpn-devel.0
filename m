Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFD1606A325
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fIdPt+HQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=eXUK8KRr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WAyilgKl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TNHgO0rW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3p/tNL71nEJdJQK8PeJ5R73MJJ5Zh9kPZZ772FtzjuY=; b=fIdPt+HQ7xo7JgFxutx/nzWG6F
	J9EcL3rVnMETfE8dKdWmLsOMsxdLzIKBB7WM5Q2JC9l3p4fmzLAGgmDPVr7aapRtX0NImzPc+5Ce7
	nt5cC53Xx5kNaIdvqYciMFh5OLOE1p5bNvd5UeCgLdhT8PnGOQuDwtmogZnzlpARd318=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2OH-000000006e4-2Ttv;
	Fri, 11 Dec 2026 15:18:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc2OE-000000006dy-2OT6
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:18:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SWm6Uz8iVsenCv12fkgh4R6sOi5Uxxau3pl92N8oj+U=; b=eXUK8KRraHMCMuKvxezvAPowgq
 uVHRGglhNQdb9FyHjNTY2oeZZpUCFQXUklpuAlGWqpO+dcVZVlitmzepKVJ8Wlcc0jJumDbDVVHiX
 ib5Lj69thyzk9aSGJpSvzro9bqelmIkHpyOPC7flikR9g+weDQdqUmtGiiIipGNHnu8Q=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SWm6Uz8iVsenCv12fkgh4R6sOi5Uxxau3pl92N8oj+U=; b=WAyilgKliT/QOyKQof5VWcQilK
 PkU1Pi+/LUfRGMbDx1jO5ZqwNFpJoz4/KbgPqqbFp01teVH7zgn+H1IoFj5+r+9/iwvMAM+JoAyVG
 l6EC86Zy+0dPmlNVVTlQm2Xo9oL/Z4bQa9+G5k2Q1zTvjxw108IQDN8gSFaQbc/wgCOo=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2OD-000000004mJ-1L0u for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:18:30 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso7859155e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797002303; x=1797607103; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SWm6Uz8iVsenCv12fkgh4R6sOi5Uxxau3pl92N8oj+U=;
 b=TNHgO0rWWQA/lFy0ASyNQb3ogkAv9Jps1GIQqhCDUL1ri1hWeIqhf8EwHxjKy0oyRq
 gG2CNxT236SxAJq9Cd6rLpMwxvtSjQ/lP3Ofn+4IdAfN27N3Vd5avWhw6ugVX9hsSROs
 P7KIWaEQm4PMllohrBIUFEZYP2RNxu1eKDZQOO7iXOmud7S932lIMX3UZRhl1jfW7z4t
 mxYKx7hOK7C5aCu2YqDtI+r6HwS7Lp44X4FTyvjyEAMuVxX8CbJCGbWrGUM/EdUYrnT+
 BHLZKY+HwLvsAsXbDV40Pz5490/7oQ948zeKhWfEHty7GT2/vQvIQtRd/cRkQoxWcJHO
 NIPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797002303; x=1797607103;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SWm6Uz8iVsenCv12fkgh4R6sOi5Uxxau3pl92N8oj+U=;
 b=UnkxyJgtkQDSboPcGgswcTREdiaQP6FqTGssl+iKagGg3hsPYIhJ98wWyaTovjAqU7
 E/f1JkQ13yv/zitBezzT/nP2tWt5G8cVabNPdZOgRDZKi1I9N+bGwqoxuQpnCugoebfB
 5NMZS44SIk2tvuSGRkdsQcfwaPa1mXt9rH1zpXvbLGwUguZe1LD7Oj+rUiwWZHSU/La/
 20GitCu90hDXqk4gadi9zeiWBJ1Xu7x65CAX2nA08E60aRr5QPZ8a3HmzVC/UQnxbFKL
 1KqBXJ5BqXG/rfcQqhkuMD3skgTv0+M0QqHEENs8/fg3NrDMGA/eYCpJCXuD06CoFnP6
 Q+mw==
X-Gm-Message-State: APuU4Z9yvfz06X75T7BZ4mGwaOyQu6LQSiUcMgc5EupV//vdHYH2WkNJ
 crB/AUvAB28fD/+gsWBfbLbedRXXRAvXR9iZc71e6Gc5v1qNbUdLBc0kMlWdZonCbhSThctP0Gg
 8zhHPe0DUr8aOmkwnz6gLBplB5YaYBTrNJnI5wTkgOpFEGFD4o4MzgUhmJfjW2McUFfk6
X-Gm-Gg: AZFdTZcrQDxVxrrvhi0SCbbsdkYbwEr6OcevfCwHak6+F2QurputwK13sMzMIwVI5eX
 EmOZ2LwoJoEdprLhWbJyaa9E43RmG3OM6REs6FdvbgK0+z+JZT0u/bqQ1HjNdLQ2heN46F85nU1
 e4YW5eTh6jTTKu044sr/q5Km8jd54pVKD7RjeBhT60Va1uaQTQM7w4KFYj2eQQ4RbswfHrhgQhy
 gh2ozy2r0xL62yAkZle/hP+Gl9xZYnfWBlCk4AIo92G0b3ezKWn1JEET8nbGl9bOUI3AsNEejbV
 pqeIImsuGXLjpWP+PNr8AkvyfdaV9S0aFtCkCHnXs09Y89IyRGC8vQ0VfOy5p6Kl8PT6FRsvfuo
 BTNUjZl2XfWJ1U8RL8Sv3msm/AAd9waiwBgg+7EM4aVFvi6w2MUAeubBeOP3CK6+E5Y/ArXQ5vX
 6L509A+yeHV8Lr2cmfFS99uXEuLsmqwsBuMmh2NZxr+elK1+TvB7VVlHxXUlJ0nCV4fYc+ZrX9J
 c1WqkF7dMDfRBDY3FVQJ2zQfQawyZTNK5sJV8P6QlBzN/5Zlc5MqHS2Vf5QgqL0jUmVmgloMkLh
 Za5rg3CniyCC4rJjQ87OD52JDQt6nOMN4JWgdHmSAGfpbKhwehUvwacSxY70iTVKvJKsWe5g0lb
 GkMds1pFLCpdrAOyLQu2bLyTSsEjQC+dhsyVnxthNmLkC+thhc2Q+y+51yrRn3/iBU+NghCiQqM
 auy/nfZqcrf2mlSJNDTTAhbC0hRelPyv2spSab
X-Received: by 2002:a05:600c:a00b:b0:4bb:d924:fc00 with SMTP id
 5b1f17b1804b1-4bc27babde4mr56802745e9.33.1797002302565; 
 Fri, 11 Dec 2026 07:18:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ab670sm55299935e9.12.2026.12.11.07.18.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:18:22 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 15:18:20 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
X-Gerrit-Change-Number: 2392
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2392?usp=email>
X-Gerrit-Commit: 0668ffc44dac349104fe0e37d4282582daa9c2f3
In-Reply-To: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkk5NTA0MTdiNzg1OTNjNWEwNGQ5NDExMmUyMmNhZTIxNDE5YmRjNDI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1c6060c36be608c5ef520c9508252ced93125e5d-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2OD-000000004mJ-1L0u
Subject: [Openvpn-devel] [M] Change in openvpn[master]: event: clean up
 function po_wait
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5526386954313445191=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5526386954313445191==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SROP9TzA1gg="; charset=UTF-8

--SROP9TzA1gg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
392?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: event: clean up func=
tion po_wait
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


event: clean up function po_wait

- Add early return to remove one level =
of indentation
- Fix various cast issues, adding required ones and
  removi=
ng superfluous ones

Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
S=
igned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2392
Message-Id: <20261211065757=2E1650-1-gert@greenie=2Emuc=
=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261211065757=2E1650=
-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=
=2Ede>
---
M src/openvpn/event=2Ec
1 file changed, 36 insertions(+), 37 del=
etions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/92/2392/3

diff --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec
i=
ndex 06df285=2E=2E60bcf74 100644
--- a/src/openvpn/event=2Ec
+++ b/src/open=
vpn/event=2Ec
@@ -835,47 +835,46 @@
 po_wait(struct event_set *es, const st=
ruct timeval *tv, struct event_set_return *out, int outlen)
 {
     struct =
po_set *pos =3D (struct po_set *)es;
-    int stat;
 
-    stat =3D poll(po=
s->events, pos->n_events, tv_to_ms_timeout(tv));
-
+    ASSERT(pos->n_event=
s >=3D 0);
+    int stat =3D poll(pos->events, (nfds_t)pos->n_events, tv_to=
_ms_timeout(tv));
     ASSERT(stat <=3D pos->n_events);
-
-    if (stat > 0=
)
+    if (stat <=3D 0)
     {
-        int i, j =3D 0;
-        const stru=
ct pollfd *pfdp =3D pos->events;
-        for (i =3D 0; i < pos->n_events &=
& j < outlen; ++i)
-        {
-            if (pfdp->revents & (POLLIN | PO=
LLPRI | POLLERR | POLLHUP | POLLOUT))
-            {
-                out->=
rwflags =3D 0;
-                if (pfdp->revents & (POLLIN | POLLPRI | POL=
LERR | POLLHUP))
-                {
-                    out->rwflags |=3D =
EVENT_READ;
-                }
-                if (pfdp->revents & POLLOUT=
)
-                {
-                    out->rwflags |=3D EVENT_WRITE;
- =
               }
-                out->arg =3D pos->args[i];
-             =
   dmsg(D_EVENT_WAIT,
-                     "PO_WAIT[%d,%d] fd=3D%d rev=3D0=
x%08x rwflags=3D0x%04x arg=3D" ptr_format " %s", i, j,
-                   =
  pfdp->fd, pfdp->revents, out->rwflags, (ptr_type)out->arg,
-             =
        pos->fast ? "" : "[scalable]");
-                ++out;
-          =
      ++j;
-            }
-            else if (pfdp->revents)
-           =
 {
-                msg(D_EVENT_ERRORS, "Error: poll: unknown revents=3D0x%=
04x for fd=3D%d",
-                    (unsigned int)pfdp->revents, pfdp->f=
d);
-            }
-            ++pfdp;
-        }
-        return j;
+    =
    return stat;
     }
-    return stat;
+
+    int j =3D 0;
+    const st=
ruct pollfd *pfdp =3D pos->events;
+    for (int i =3D 0; i < pos->n_events=
 && j < outlen; ++i)
+    {
+        if (pfdp->revents & (POLLIN | POLLPRI =
| POLLERR | POLLHUP | POLLOUT))
+        {
+            out->rwflags =3D 0;=

+            if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | POLLHUP))
+=
            {
+                out->rwflags |=3D EVENT_READ;
+            }=

+            if (pfdp->revents & POLLOUT)
+            {
+                =
out->rwflags |=3D EVENT_WRITE;
+            }
+            out->arg =3D pos=
->args[i];
+            dmsg(D_EVENT_WAIT,
+                 "PO_WAIT[%d,%d=
] fd=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D" ptr_format " %s", i, j,
+  =
               pfdp->fd, (unsigned int)pfdp->revents, out->rwflags, (ptr_ty=
pe)out->arg,
+                 pos->fast ? "" : "[scalable]");
+           =
 ++out;
+            ++j;
+        }
+        else if (pfdp->revents)
+    =
    {
+            msg(D_EVENT_ERRORS, "Error: poll: unknown revents=3D0x%0=
4x for fd=3D%d",
+                (unsigned int)pfdp->revents, pfdp->fd);
+=
        }
+        ++pfdp;
+    }
+    return j;
 }
 
 static struct event_=
set *

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchse=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I950417b7=
8593c5a04d94112e22cae21419bdc425
Gerrit-Change-Number: 2392
Gerrit-PatchSet=
: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>

--SROP9TzA1gg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2392?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">event: clean up function po_wait<br><br>- Add early return to remove on=
e level of indentation<br>- Fix various cast issues, adding required ones a=
nd<br>  removing superfluous ones<br><br>Change-Id: I950417b78593c5a04d9411=
2e22cae21419bdc425<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>G=
errit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392<br>Message-Id: &=
lt;20261211065757=2E1650-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261211065757=2E1650-1-gert@greenie=2Emuc=2E=
de<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/openvpn/event=2Ec<br>1 file changed, 36 insertions(+), 37 deletions(=
-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/92/2392/3</pre><pre style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/event=2Ec b/=
src/openvpn/event=2Ec</span><br><span>index 06df285=2E=2E60bcf74 100644</sp=
an><br><span>--- a/src/openvpn/event=2Ec</span><br><span>+++ b/src/openvpn/=
event=2Ec</span><br><span>@@ -835,47 +835,46 @@</span><br><span> po_wait(st=
ruct event_set *es, const struct timeval *tv, struct event_set_return *out,=
 int outlen)</span><br><span> {</span><br><span>     struct po_set *pos =3D=
 (struct po_set *)es;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    int stat;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    stat =3D poll(pos-&gt;events, pos-&gt;n_events, tv_to_ms_time=
out(tv));</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(pos-&gt;n_events &gt=
;=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int sta=
t =3D poll(pos-&gt;events, (nfds_t)pos-&gt;n_events, tv_to_ms_timeout(tv));=
</span><br><span>     ASSERT(stat &lt;=3D pos-&gt;n_events);</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    if (stat &gt; 0)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (stat &lt;=3D 0)</span><br><span>     {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        int i, j =3D 0;</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        const struct pollfd *=
pfdp =3D pos-&gt;events;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        for (i =3D 0; i &lt; pos-&gt;n_events &amp;&amp; j &lt; outlen; =
++i)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-            if (pfdp-&gt;reve=
nts &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                out-&gt;rwflags =3D 0;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                if (pfdp-&=
gt;revents &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP))</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    out-&gt;rwflags |=3D EV=
ENT_READ;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
if (pfdp-&gt;revents &amp; POLLOUT)</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                    out-&gt;rwflags |=3D EVENT_WRITE;</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                }</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                out-&gt;arg =3D pos-&=
gt;args[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      dmsg(D_EVENT_WAIT,</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                     &quot;PO_WAIT[%d,%d] fd=3D%d rev=3D0x%08x rwflags=
=3D0x%04x arg=3D&quot; ptr_format &quot; %s&quot;, i, j,</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                     pfdp-&gt;fd, pfdp-&=
gt;revents, out-&gt;rwflags, (ptr_type)out-&gt;arg,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                     pos-&gt;fast ? &quot;&=
quot; : &quot;[scalable]&quot;);</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                ++out;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                ++j;</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            else if (pfdp-&gt;revents)</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                msg(D_EVENT_ERRORS, &quot;Error: poll: unknown =
revents=3D0x%04x for fd=3D%d&quot;,</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-                    (unsigned int)pfdp-&gt;revents, pfdp-&gt;=
fd);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            }</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            ++pfdp;</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        return j;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        return stat;</span><br><span>    =
 }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return stat;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int j =3D 0;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    const struct pollfd *pfdp =3D pos-&gt;ev=
ents;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int i=
 =3D 0; i &lt; pos-&gt;n_events &amp;&amp; j &lt; outlen; ++i)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (pfdp-&gt;revents &amp; (POLLIN | P=
OLLPRI | POLLERR | POLLHUP | POLLOUT))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            out-&gt;rwflags =3D 0;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            if (pfdp-&gt;revents &amp; (POLLIN | PO=
LLPRI | POLLERR | POLLHUP))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                out-&gt;rwflags |=3D EVENT_READ;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            if (pfdp-&gt;revents &amp; POLLOUT)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                out-&gt;rwfl=
ags |=3D EVENT_WRITE;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        out-&gt;arg =3D pos-&gt;args[i];</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            dmsg(D_EVENT_WAIT,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                 &quot;PO_WAIT[%d,%d] fd=
=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D&quot; ptr_format &quot; %s&quot;=
, i, j,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
     pfdp-&gt;fd, (unsigned int)pfdp-&gt;revents, out-&gt;rwflags, (ptr_typ=
e)out-&gt;arg,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
            pos-&gt;fast ? &quot;&quot; : &quot;[scalable]&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            ++out;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            ++j;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        else if (pfdp-&gt;revents)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            msg(D_EVENT_ERRORS, &quo=
t;Error: poll: unknown revents=3D0x%04x for fd=3D%d&quot;,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                (unsigned int)pfdp-&=
gt;revents, pfdp-&gt;fd);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    ++pfdp;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    return j;</span><b=
r><span> }</span><br><span> </span><br><span> static struct event_set *</sp=
an><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2392?usp=3Demail">change 2392</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2392?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419=
bdc425 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2392 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourcefo=
rge=2Enet&gt; </div>

</body></html>
--SROP9TzA1gg=--


--===============5526386954313445191==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5526386954313445191==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5526386954313445191==--

