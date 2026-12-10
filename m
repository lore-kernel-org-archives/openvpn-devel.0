Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC997606A31D
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FRyl/VxJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aYkFEDjG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=gUVurRCA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=CZ4qV+TD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SVKt2gLktRh31uagEUMPTTy4ke81z1cN5ZWKvHg/Fwc=; b=FRyl/VxJ1Bqmhtfa9XjSpoeur3
	f9jSg4JsnLDgCQublQczT6EC45HPWBvJXdmWZed9/2avlJXWhIgb6JjiHp2DVXur9TXM7Ql23reWu
	uiw8vwIsOcmred5Y3KVsJwXOr/BU7yz2y1teOkCEluooy/nP9S+UVIoKVZ07rNyhxJdc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbm8A-000000005DZ-0QZF;
	Thu, 10 Dec 2026 21:56:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbm89-000000005DT-2hPC
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:56:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jORm5s9bycaoyJJbKNwZkjaeKTX27TYFuQ2L/JEPCtw=; b=aYkFEDjGp3TfGYgXJgfX3lIcWm
 btx1zXMBC2yk7V/BDpIoWe2/xzv1kuPo0K8l6sIalwzKefSJc65LIJPI+zh7YyQTTnAZHs/gCkDfL
 ukoO/o/dyPv2YSDbUwsO6vNS51iBM9n64uK4TgHo9ebXtOid1lgdxqAFGq7z6fSkuLgw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jORm5s9bycaoyJJbKNwZkjaeKTX27TYFuQ2L/JEPCtw=; b=gUVurRCACm1k5iz0QIN+fKNIxc
 A7LPI59kiweF7dxDcbAfLO76EW9APvd2XR1kk4FRyNjk0T3k/KALMDhZF7B3bRoKppcOXKfytpkPp
 xoO7dyt4oTHGaM1Q19e4B38Ns5xc7tW+E0yszZBAhb4JhkH2dSHcolIuO80BDorqIHJw=;
Received: from mail-ed1-f44.google.com ([209.85.208.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbm88-000000007ZH-36lH for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 21:56:49 +0000
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6bab10842f8so4918a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 13:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796939802; x=1797544602; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jORm5s9bycaoyJJbKNwZkjaeKTX27TYFuQ2L/JEPCtw=;
 b=CZ4qV+TDiEau/jZMoRIgA1MkIdPdXHfAGnvcfuP/hSe5qVWlMmoSrB5tcHjpS3Gmy1
 J9IG56BbviFQrxz8EYHKFiTL33MYZ8sXpcXDnfzNyABsCEPIGldVZCiODVXzwddiZkwI
 SH1pird77JbWhksKL8uQLbdt4o2rEjsg9gar6+tA9dF2dQkN2E9qT8iBEDFboHTG2evn
 brS3b9sLcGEL+9XGELzGQs5hsPk2I8L0zKSbkH4Y5ESQFR9kuXmE1OHo1IARretfNicN
 kgdsOBtioYRcItfmWMd2ddAvMpc9wotiCroMaCrs7T5PvNnj8tvXr/xtQisO4rZNaXxt
 revg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796939802; x=1797544602;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jORm5s9bycaoyJJbKNwZkjaeKTX27TYFuQ2L/JEPCtw=;
 b=Siv64NmE6IBZn5CpecqW96QAQdAKG6XUE+HsTKWVcZS6Z4LMglMBmuVixVA/NQo+iP
 Jyd4gsXHyg2yUqvLdzEEyH6MpXLhpAow4Q3fXndqVbdmzktjE5m5P/9KBl6eDhYDuz4o
 wRa/SC2BBBGdJ+QsyPtADhMvihJ4k8IvIqMsD1aQ1b2gsPOLUgOgnwWep13zw4OnqXgi
 WkB2vkN+QrSMQ9pwbDz4JKDGyyivOnZfciDm1kgqPrmntCYWQoimIXXFnRdUwsm7xbAp
 GKXnd0XgEUGQzIW+Q18XPktDifrFDWc379jmzqlZLiJUYdTZu+mD5IjMi83Lnw1kFSfj
 79ng==
X-Gm-Message-State: AB4q+uHkaYQscctrq5U0+Cy/v2W14nmem8tyhzT1CnFQC3NXetagwJKJ
 wiCJfFb98oAtpAmRAxMeEDMic9AGl4epqSkGutCyPFkVoPZXwFPrMNeofkpxq5Khz32TYdvgiQA
 lWAS432HobiOlxiqT2tVBjSUR6pCsqVOVWanB+MfOZ56yCmHM+xZ8ExfVfY+mKA40qMNwCYvNib
 jveLFDxg==
X-Gm-Gg: AZFdTZdlpR6M8d/NS9YK5G1Y+kDJvPGXXkoGqVpoK0NtSr486yNUPPALlKbwyCm0B0g
 TcGs0LNLvGyewnhmr6vIy0FRxzb39269FZfrhe9lC0cuX20PvLKR5FMyeUigkwCJvEFXvQcd9Dq
 Q2rriNmRgkBUIP6h0/oTXklPzk2RZ7AzYt0l2oqDbjNoIyvdIO3bCpq3hA4mrmQGkxZZisto/Ql
 bw9M7tma6HJus4R5RFiZUNd0B1S+e2kjmlgMkkMGlEHOOQTCI2Ybc8igKsEEzSyJ8eVocMzbVXf
 emP2tnh3MGL2HGi8ULd0YeAxRzvf+90s/VLVNg0U1V09OjjKRg6pt7NqLPnmVcaPacEbsplQl58
 u8HsChgtx6+7wv1ctwGR3kcHa+BWj9blaJJsUZA3E2rBlLds/YgTmEhL8VsVLF/V9KMBfnM4j8D
 0WLxbYfzVrhLa/fR1ombQOJHBIVzujC20uxyupTd9u/xa38UECh2UtAA+IB2WaEZU4XV2fHtWqR
 pc7wE+wF90k9mZcqzlACqTjVuGnQ/pjHg4DUxwm2+zsz7u9aAyaVwOTjcEsYRTXbM5rqs2pXR4O
 KYsGmSni2/R23XZ47ExdE5x4oB3l2aKtTWRQeKrhFCJBJmldWDOS86CfU0Qt/OpekQI88k6eYOW
 qC6Hg+8tcKSQypdWg9tQYFzTEjVl9Duf24aQmLs7e4m2AlSGzVtilES/m3x66shQVmO0+psi6vC
 1usF6irOmxYxWq8j8=
X-Received: by 2002:a05:600c:630f:b0:4bb:5fd1:92aa with SMTP id
 5b1f17b1804b1-4bc286e088fmr6160045e9.15.1796938211170; 
 Thu, 10 Dec 2026 13:30:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27f4a35fsm16967005e9.12.2026.12.10.13.30.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 13:30:10 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 21:30:07 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
X-Gerrit-Change-Number: 2392
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2392?usp=email>
X-Gerrit-Commit: de1dd87b7ca182beb481583af77056239af81c3b
In-Reply-To: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkk5NTA0MTdiNzg1OTNjNWEwNGQ5NDExMmUyMmNhZTIxNDE5YmRjNDI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <79cd182569e59b2b9ddce3887d9c483d8283bbf8-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbm88-000000007ZH-36lH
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8961451473989139857=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8961451473989139857==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="l5ie7MtyD0g="; charset=UTF-8

--l5ie7MtyD0g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like y=
ou to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2392?usp=3Demail

to look at the new patch set (#2)=2E

The f=
ollowing approvals got outdated and were removed:
Code-Review-1 by R=C4=83z=
van Cojocaru


Change subject: event: clean up function po_wait
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

event: clean up functi=
on po_wait

- Add early return to remove one level of indentation
- Fix var=
ious cast issues, adding required ones and
  removing superfluous ones

Cha=
nge-Id: I950417b78593c5a04d94112e22cae21419bdc425
Signed-off-by: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>
---
M src/openvpn/event=2Ec
1 file change=
d, 36 insertions(+), 37 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2E=
net:29418/openvpn refs/changes/92/2392/2

diff --git a/src/openvpn/event=2E=
c b/src/openvpn/event=2Ec
index 06df285=2E=2E60bcf74 100644
--- a/src/openv=
pn/event=2Ec
+++ b/src/openvpn/event=2Ec
@@ -835,47 +835,46 @@
 po_wait(str=
uct event_set *es, const struct timeval *tv, struct event_set_return *out, =
int outlen)
 {
     struct po_set *pos =3D (struct po_set *)es;
-    int st=
at;
 
-    stat =3D poll(pos->events, pos->n_events, tv_to_ms_timeout(tv));=

-
+    ASSERT(pos->n_events >=3D 0);
+    int stat =3D poll(pos->events, (=
nfds_t)pos->n_events, tv_to_ms_timeout(tv));
     ASSERT(stat <=3D pos->n_e=
vents);
-
-    if (stat > 0)
+    if (stat <=3D 0)
     {
-        int i, j=
 =3D 0;
-        const struct pollfd *pfdp =3D pos->events;
-        for (i=
 =3D 0; i < pos->n_events && j < outlen; ++i)
-        {
-            if (p=
fdp->revents & (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))
-         =
   {
-                out->rwflags =3D 0;
-                if (pfdp->revent=
s & (POLLIN | POLLPRI | POLLERR | POLLHUP))
-                {
-           =
         out->rwflags |=3D EVENT_READ;
-                }
-                =
if (pfdp->revents & POLLOUT)
-                {
-                    out->r=
wflags |=3D EVENT_WRITE;
-                }
-                out->arg =3D p=
os->args[i];
-                dmsg(D_EVENT_WAIT,
-                     "PO_=
WAIT[%d,%d] fd=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D" ptr_format " %s",=
 i, j,
-                     pfdp->fd, pfdp->revents, out->rwflags, (ptr_ty=
pe)out->arg,
-                     pos->fast ? "" : "[scalable]");
-       =
         ++out;
-                ++j;
-            }
-            else if (=
pfdp->revents)
-            {
-                msg(D_EVENT_ERRORS, "Error: =
poll: unknown revents=3D0x%04x for fd=3D%d",
-                    (unsigned=
 int)pfdp->revents, pfdp->fd);
-            }
-            ++pfdp;
-       =
 }
-        return j;
+        return stat;
     }
-    return stat;
+
+   =
 int j =3D 0;
+    const struct pollfd *pfdp =3D pos->events;
+    for (int=
 i =3D 0; i < pos->n_events && j < outlen; ++i)
+    {
+        if (pfdp->r=
events & (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))
+        {
+    =
        out->rwflags =3D 0;
+            if (pfdp->revents & (POLLIN | POLL=
PRI | POLLERR | POLLHUP))
+            {
+                out->rwflags |=3D=
 EVENT_READ;
+            }
+            if (pfdp->revents & POLLOUT)
+    =
        {
+                out->rwflags |=3D EVENT_WRITE;
+            }
+ =
           out->arg =3D pos->args[i];
+            dmsg(D_EVENT_WAIT,
+    =
             "PO_WAIT[%d,%d] fd=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D" =
ptr_format " %s", i, j,
+                 pfdp->fd, (unsigned int)pfdp->rev=
ents, out->rwflags, (ptr_type)out->arg,
+                 pos->fast ? "" : =
"[scalable]");
+            ++out;
+            ++j;
+        }
+        el=
se if (pfdp->revents)
+        {
+            msg(D_EVENT_ERRORS, "Error: p=
oll: unknown revents=3D0x%04x for fd=3D%d",
+                (unsigned int)=
pfdp->revents, pfdp->fd);
+        }
+        ++pfdp;
+    }
+    return j;=

 }
 
 static struct event_set *

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2392?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
Gerrit-Change-N=
umber: 2392
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lichte=
nheld=2Ecom>

--l5ie7MtyD0g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #2</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
2?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">eve=
nt: clean up function po_wait<br><br>- Add early return to remove one level=
 of indentation<br>- Fix various cast issues, adding required ones and<br> =
 removing superfluous ones<br><br>Change-Id: I950417b78593c5a04d94112e22cae=
21419bdc425<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt;<br>---<br>M src/openvpn/event=2Ec<br>1 file changed, 36 insertions(+),=
 37 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/92/2392/2</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/event=2Ec b/src/openvpn/event=2Ec</span><br><span>index 06df285=2E=2E60bc=
f74 100644</span><br><span>--- a/src/openvpn/event=2Ec</span><br><span>+++ =
b/src/openvpn/event=2Ec</span><br><span>@@ -835,47 +835,46 @@</span><br><sp=
an> po_wait(struct event_set *es, const struct timeval *tv, struct event_se=
t_return *out, int outlen)</span><br><span> {</span><br><span>     struct p=
o_set *pos =3D (struct po_set *)es;</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-    int stat;</span><br><span> </span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    stat =3D poll(pos-&gt;events, pos-&gt;n_events,=
 tv_to_ms_timeout(tv));</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(pos-&g=
t;n_events &gt;=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    int stat =3D poll(pos-&gt;events, (nfds_t)pos-&gt;n_events, tv_to_ms=
_timeout(tv));</span><br><span>     ASSERT(stat &lt;=3D pos-&gt;n_events);<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if (stat &gt; 0)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    if (stat &lt;=3D 0)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        int i, j=
 =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        const =
struct pollfd *pfdp =3D pos-&gt;events;</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        for (i =3D 0; i &lt; pos-&gt;n_events &amp;&amp; =
j &lt; outlen; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if=
 (pfdp-&gt;revents &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                out-&gt;rwflag=
s =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
   if (pfdp-&gt;revents &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP))</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                    out-&gt;rwf=
lags |=3D EVENT_READ;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
            if (pfdp-&gt;revents &amp; POLLOUT)</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                    out-&gt;rwflags |=3D EVENT_WRITE;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                }</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                out-&gt;a=
rg =3D pos-&gt;args[i];</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                dmsg(D_EVENT_WAIT,</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                     &quot;PO_WAIT[%d,%d] fd=3D%d rev=3D0x%0=
8x rwflags=3D0x%04x arg=3D&quot; ptr_format &quot; %s&quot;, i, j,</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-                     pfdp-&gt;=
fd, pfdp-&gt;revents, out-&gt;rwflags, (ptr_type)out-&gt;arg,</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                     pos-&gt;fast ?=
 &quot;&quot; : &quot;[scalable]&quot;);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                ++out;</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                ++j;</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            else if (pfdp-&gt;revents)</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                msg(D_EVENT_ERRORS, &quot;Error: poll: =
unknown revents=3D0x%04x for fd=3D%d&quot;,</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                    (unsigned int)pfdp-&gt;revents, p=
fdp-&gt;fd);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ++pfd=
p;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        return j;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        return stat;</span><br><s=
pan>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return =
stat;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    int j =3D 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const struct pollfd *pfdp =3D po=
s-&gt;events;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fo=
r (int i =3D 0; i &lt; pos-&gt;n_events &amp;&amp; j &lt; outlen; ++i)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        if (pfdp-&gt;revents &amp; (PO=
LLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            out-&gt;rwflags =3D 0;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            if (pfdp-&gt;revents &amp; (P=
OLLIN | POLLPRI | POLLERR | POLLHUP))</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                out-&gt;rwflags |=3D EVENT_READ;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            if (pfdp-&gt;revents &amp; P=
OLLOUT)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                ou=
t-&gt;rwflags |=3D EVENT_WRITE;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            out-&gt;arg =3D pos-&gt;args[i];</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            dmsg(D_EVENT_WAIT,</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                 &quot;PO_WAIT[%d=
,%d] fd=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D&quot; ptr_format &quot; %=
s&quot;, i, j,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
            pfdp-&gt;fd, (unsigned int)pfdp-&gt;revents, out-&gt;rwflags, (=
ptr_type)out-&gt;arg,</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+                 pos-&gt;fast ? &quot;&quot; : &quot;[scalable]&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ++out;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            ++j;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        else if (pfdp-&gt;revents)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_EVENT_ERRORS=
, &quot;Error: poll: unknown revents=3D0x%04x for fd=3D%d&quot;,</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                (unsigned int)=
pfdp-&gt;revents, pfdp-&gt;fd);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        ++pfdp;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return j;</s=
pan><br><span> }</span><br><span> </span><br><span> static struct event_set=
 *</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2392?usp=3Demail">change 2392</a>=2E To unsubscribe, or for=
 help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http:/=
/schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"=
http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail"/><meta itemprop=3D"name" c=
ontent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-M=
essageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: I950417b78593c5a04d94112e22ca=
e21419bdc425 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2392=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2E=
com&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>

</body></html>
--l5ie7MtyD0g=--


--===============8961451473989139857==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8961451473989139857==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8961451473989139857==--

