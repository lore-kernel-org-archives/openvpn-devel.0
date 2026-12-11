Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22042606A329
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Ocx5EmsM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OB4s67Db;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l1B2Wrxv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=FbucQUuG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z/vEuSsE7HHPvZFjdcAs4e65QaW+hDwVL+ftixKm044=; b=Ocx5EmsMIojzKaB9caAKbJ09kR
	HajUDfchADab9SHP884XKO+47wAbjFiowFU7WRC3u1dcSBjeHjlUUoKFi6oYtBdu2K61hLM11xDqT
	xHCiARHXnc+oOkVxN9uScuZ6+GTDl38P1YsHZGHZV+d96jypg7/7kkFHuToeTH0hXB9c=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc2OK-000000003at-3TAL;
	Fri, 11 Dec 2026 15:18:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc2OK-000000003ak-0Y3O
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:18:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1DTo19JzglB0d7jEgG2h3+KASZtgjk0bdo3Fu0xH0cg=; b=OB4s67DbBXBaxSKtSBA6Yd1OB0
 fMnPQB1ZTFMyD1yETslYeLbRAPDWkkxrCLORApDaLSrOEO3FQW55EjKjKQgG4nAsJq+IhhdkiBbWo
 bsHeBnfw76I/Kk7qGRmwZdANRkdHxCxZfGMEpbTISwFKa5IqMXgiWt/pZZqpDN9UMv20=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1DTo19JzglB0d7jEgG2h3+KASZtgjk0bdo3Fu0xH0cg=; b=l1B2WrxvKoa9ANuNtXq7+t3u3e
 aDYkgKBp4BXu6GuWtxo9JhmMiaPMk3nBTQmttCjE92ibWnsvd0XSIkJ4u+XJ7nJY3NjZO4YTEOo36
 UhI1EV2t4DQ7yZeNuvlZTrozVWMrmPe7zjzeAme/ZP7yNlxSSaY64ZTmkGaLkCXp5dt0=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc2OE-000000002xi-1mbQ for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 15:18:31 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so559130f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 07:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797002304; x=1797607104; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1DTo19JzglB0d7jEgG2h3+KASZtgjk0bdo3Fu0xH0cg=;
 b=FbucQUuGMZRgXS69KQ4Ui6Oqv4265At7Hdp7MWkC652KcjLL1KWkbDUZ8kVe8BJwjb
 2If7SvhHL2kMyvWpnLxsrodPsDRqSDU1jpwENHn+THWgaxng/munB9dkssc+gNi89YHb
 q3KJoq4YT0iMbFoaamRnaH2Z3EmuDFKX2p/JEUC+h8b4lYXyNB0XnL8AcT1Eho9IXc8W
 faoN/UMrX9VgTK2qdS4R6xdCtTNqm4Bh6pOX79XoFtqQyZrYUFzpex/s2r0YA/URsVGW
 WWTDocBQHXasQVz2fJKfT2GMxPfM611GgnGPQ0qL69Fx0gmEBbvvWJ9sZ9zNvYWB4Atl
 aMBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797002304; x=1797607104;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1DTo19JzglB0d7jEgG2h3+KASZtgjk0bdo3Fu0xH0cg=;
 b=Qvs9TL3rTHobCEVNuUaVD8g2xik+yJSV/lK0kDUYetCfSpGmGzi5e3ovAnUurUpa+W
 KvnWeDQI9sm4Xf9i+MvFdHlNZd5bVA4WyOVGpP9tGuDaLJbejQzPpunOXypbYVTvHGgf
 TP3vK99fQ7IB5iPJrezP9WZx8131e+Kew1L9ze4bqfed8+DQoEvUXC7nbxn6QwhQNxsk
 L9jOiFNYU1q22f9ZVbUAZlTrMiaa9wtM4XQzwL+HW3idQxkVhqI9NJ3+mxWr0/wuR0V0
 Qt04FO5kjMWT4dSvx0HYE74sGBAp46OUryFg+QRcDacY5jMkOrShhovx3M/lrtLyaB9o
 iw2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEeCzpdh3SooeG53DpPNQaNBRLfwdXJmgg885PdxF+hxMq9kNX+PgnuF/15a0fx3hH7tCAyOO8T2f55vJII@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE8qHaias2aNcq63j4Uer42W2zj4ypjSUSYDS3m0JHVhcnAYX+0
 InSKrDH8p2yKYjTwrMpvOfKuZcaKTJAQYyrlpmFVB8l3rUOaq26R0DhcCU+v8lTzXypyvz0LHT3
 qVA5WQtuGPNsvJYN//0NfV/Uq6Lf+me+AtB9zNZkEGwHYaknowwp5ctR0bDN6suK0SYa9bR+HRf
 8J6Bitxg==
X-Gm-Gg: AZFdTZcfcjEU1rKQgYcWmXenuFcaC5AYE5VDnw1k2iUbI5XqMC6A/pXCnRpcnRUOlM/
 MM0ZjE48euLv2Njdrpdg7gPpjM5WneFiqosMSlgsM9jfLBZATWPHnRuczQTEoctfkn37kkDLafk
 LjEWeyhRRyzmBGBOxhNO0MFvGzGuC+CDPPeLBUWwD8y9b2SuKi82jKokxXM4yuqySOjpPEiMOcO
 Eijk3NVHfIupGg7TTcNBIC6k8jmgwOvmSNKNNIwprW4J4dgQqV/DfDMIjGOtfVpZ4LOvSlyy/9V
 o8CcIaUU1D0epdnJfxVxHgu3208MjIrZgwrwTAoxbwAk2ZSoE7MLLRP3XfPdCL2dciv1OV92PnC
 UGD4qIjpdsVyRBZ4sUXLM8UAP9UM4+jcQGupiJPCxoxMxA0LMe4Rvem6SJvunCldyG5zwHSyJQg
 cwbo/wQ2D+xGmZbVrijIuvy+4TRc6E6QKE49bX72bhOcxgTQJVwddZnC9jPKRor5tW2JHLkjAbx
 SNLfQMxViLVoFo/FvbZgd96A/1mZbDmTbkf6Tt1GBuNh3mBy8Qx2bIStLZZ7SRjoyfl5rbixsh1
 v/JJ7YWCFhqVRm09IuNByG0BUupMAN6DkdgGbMcpKB2bKg/5xLLt8d39uCxEBcknWpadXfQECi+
 4G5bP1nX1Waj+mibYS3CrR182GpNoWXgQZvmUV2ciTO37rIOUS6Dpc1161PzPNhgV21w3Qfx6RM
 WZIzqsfFjHMzQmxcQazxAEDmIrDMux4hXN8SLu3sLMKrM=
X-Received: by 2002:a05:6000:27dc:b0:4a7:1428:13dd with SMTP id
 ffacd0b85a97d-4e33d264eefmr3687947f8f.21.1797002303435; 
 Fri, 11 Dec 2026 07:18:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f8b90sm6077495f8f.1.2026.12.11.07.18.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:18:23 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 15:18:22 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
X-Gerrit-Change-Number: 2392
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2392?usp=email>
X-Gerrit-Commit: 0668ffc44dac349104fe0e37d4282582daa9c2f3
In-Reply-To: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkk5NTA0MTdiNzg1OTNjNWEwNGQ5NDExMmUyMmNhZTIxNDE5YmRjNDI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1c6060c36be608c5ef520c9508252ced93125e5d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc2OE-000000002xi-1mbQ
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1015745686025229504=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1015745686025229504==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/mUaeTmC5kM="; charset=UTF-8

--/mUaeTmC5kM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2392?usp=3Demail )

Change subject: event: clean up function po=
_wait
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

event: =
clean up function po_wait

- Add early return to remove one level of indent=
ation
- Fix various cast issues, adding required ones and
  removing superf=
luous ones

Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
Signed-off=
-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru =
<razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2392
Message-Id: <20261211065757=2E1650-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://lore=2Ekernel=2Eorg/openvpn-devel/20261211065757=2E1650-1-gert@gre=
enie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M=
 src/openvpn/event=2Ec
1 file changed, 36 insertions(+), 37 deletions(-)


=


diff --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec
index 06df285=
=2E=2E60bcf74 100644
--- a/src/openvpn/event=2Ec
+++ b/src/openvpn/event=2E=
c
@@ -835,47 +835,46 @@
 po_wait(struct event_set *es, const struct timeval=
 *tv, struct event_set_return *out, int outlen)
 {
     struct po_set *pos =
=3D (struct po_set *)es;
-    int stat;
 
-    stat =3D poll(pos->events, p=
os->n_events, tv_to_ms_timeout(tv));
-
+    ASSERT(pos->n_events >=3D 0);
+=
    int stat =3D poll(pos->events, (nfds_t)pos->n_events, tv_to_ms_timeout(=
tv));
     ASSERT(stat <=3D pos->n_events);
-
-    if (stat > 0)
+    if (s=
tat <=3D 0)
     {
-        int i, j =3D 0;
-        const struct pollfd *p=
fdp =3D pos->events;
-        for (i =3D 0; i < pos->n_events && j < outlen=
; ++i)
-        {
-            if (pfdp->revents & (POLLIN | POLLPRI | POLL=
ERR | POLLHUP | POLLOUT))
-            {
-                out->rwflags =3D =
0;
-                if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | POLLH=
UP))
-                {
-                    out->rwflags |=3D EVENT_READ;
=
-                }
-                if (pfdp->revents & POLLOUT)
-         =
       {
-                    out->rwflags |=3D EVENT_WRITE;
-             =
   }
-                out->arg =3D pos->args[i];
-                dmsg(D_EV=
ENT_WAIT,
-                     "PO_WAIT[%d,%d] fd=3D%d rev=3D0x%08x rwflag=
s=3D0x%04x arg=3D" ptr_format " %s", i, j,
-                     pfdp->fd, =
pfdp->revents, out->rwflags, (ptr_type)out->arg,
-                     pos-=
>fast ? "" : "[scalable]");
-                ++out;
-                ++j;
-=
            }
-            else if (pfdp->revents)
-            {
-        =
        msg(D_EVENT_ERRORS, "Error: poll: unknown revents=3D0x%04x for fd=
=3D%d",
-                    (unsigned int)pfdp->revents, pfdp->fd);
-     =
       }
-            ++pfdp;
-        }
-        return j;
+        return=
 stat;
     }
-    return stat;
+
+    int j =3D 0;
+    const struct pollf=
d *pfdp =3D pos->events;
+    for (int i =3D 0; i < pos->n_events && j < ou=
tlen; ++i)
+    {
+        if (pfdp->revents & (POLLIN | POLLPRI | POLLERR =
| POLLHUP | POLLOUT))
+        {
+            out->rwflags =3D 0;
+        =
    if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | POLLHUP))
+          =
  {
+                out->rwflags |=3D EVENT_READ;
+            }
+        =
    if (pfdp->revents & POLLOUT)
+            {
+                out->rwfla=
gs |=3D EVENT_WRITE;
+            }
+            out->arg =3D pos->args[i];=

+            dmsg(D_EVENT_WAIT,
+                 "PO_WAIT[%d,%d] fd=3D%d =
rev=3D0x%08x rwflags=3D0x%04x arg=3D" ptr_format " %s", i, j,
+            =
     pfdp->fd, (unsigned int)pfdp->revents, out->rwflags, (ptr_type)out->ar=
g,
+                 pos->fast ? "" : "[scalable]");
+            ++out;
+ =
           ++j;
+        }
+        else if (pfdp->revents)
+        {
+   =
         msg(D_EVENT_ERRORS, "Error: poll: unknown revents=3D0x%04x for fd=
=3D%d",
+                (unsigned int)pfdp->revents, pfdp->fd);
+        }=

+        ++pfdp;
+    }
+    return j;
 }
 
 static struct event_set *

--=
 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demai=
l
To unsubscribe, or for help writing mail filters, visit https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Proje=
ct: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I950417b78593c5a04d9411=
2e22cae21419bdc425
Gerrit-Change-Number: 2392
Gerrit-PatchSet: 3
Gerrit-Own=
er: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razv=
anc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefo=
rge=2Enet>

--/mUaeTmC5kM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2392?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">event: clean up function po_wait<b=
r><br>- Add early return to remove one level of indentation<br>- Fix variou=
s cast issues, adding required ones and<br>  removing superfluous ones<br><=
br>Change-Id: I950417b78593c5a04d94112e22cae21419bdc425<br>Signed-off-by: F=
rank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2392<br>Message-Id: &lt;20261211065757=2E1650-1-gert@greeni=
e=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261211=
065757=2E1650-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;=
gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/event=2Ec<br>1 file cha=
nged, 36 insertions(+), 37 deletions(-)<br><br></pre>
<pre style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/o=
penvpn/event=2Ec b/src/openvpn/event=2Ec</span><br><span>index 06df285=2E=
=2E60bcf74 100644</span><br><span>--- a/src/openvpn/event=2Ec</span><br><sp=
an>+++ b/src/openvpn/event=2Ec</span><br><span>@@ -835,47 +835,46 @@</span>=
<br><span> po_wait(struct event_set *es, const struct timeval *tv, struct e=
vent_set_return *out, int outlen)</span><br><span> {</span><br><span>     s=
truct po_set *pos =3D (struct po_set *)es;</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    int stat;</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    stat =3D poll(pos-&gt;events, pos-&gt;n=
_events, tv_to_ms_timeout(tv));</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSER=
T(pos-&gt;n_events &gt;=3D 0);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    int stat =3D poll(pos-&gt;events, (nfds_t)pos-&gt;n_events, =
tv_to_ms_timeout(tv));</span><br><span>     ASSERT(stat &lt;=3D pos-&gt;n_e=
vents);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-    if (stat &gt; 0)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    if (stat &lt;=3D 0)</span><br>=
<span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        i=
nt i, j =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 const struct pollfd *pfdp =3D pos-&gt;events;</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        for (i =3D 0; i &lt; pos-&gt;n_events &amp=
;&amp; j &lt; outlen; ++i)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     if (pfdp-&gt;revents &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP | POL=
LOUT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                out-&gt=
;rwflags =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
          if (pfdp-&gt;revents &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP)=
)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                    out-=
&gt;rwflags |=3D EVENT_READ;</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-                }</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                if (pfdp-&gt;revents &amp; POLLOUT)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                {</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                    out-&gt;rwflags |=3D EVENT=
_WRITE;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
  }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                ou=
t-&gt;arg =3D pos-&gt;args[i];</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                dmsg(D_EVENT_WAIT,</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                     &quot;PO_WAIT[%d,%d] fd=3D%d rev=
=3D0x%08x rwflags=3D0x%04x arg=3D&quot; ptr_format &quot; %s&quot;, i, j,</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                     pf=
dp-&gt;fd, pfdp-&gt;revents, out-&gt;rwflags, (ptr_type)out-&gt;arg,</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-                     pos-&gt=
;fast ? &quot;&quot; : &quot;[scalable]&quot;);</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-                ++out;</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                ++j;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-            else if (pfdp-&gt;revents)</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                msg(D_EVENT_ERRORS, &quot;Error:=
 poll: unknown revents=3D0x%04x for fd=3D%d&quot;,</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                    (unsigned int)pfdp-&gt;rev=
ents, pfdp-&gt;fd);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  ++pfdp;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        return j;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        return stat;</span=
><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
return stat;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    int j =3D 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    const struct pollfd *pfdp=
 =3D pos-&gt;events;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    for (int i =3D 0; i &lt; pos-&gt;n_events &amp;&amp; j &lt; outlen; ++=
i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        if (pfdp-&gt;revents &a=
mp; (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            out-&gt;rwflags =3D 0;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            if (pfdp-&gt;revents &am=
p; (POLLIN | POLLPRI | POLLERR | POLLHUP))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                out-&gt;rwflags |=3D EVENT_READ;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+            if (pfdp-&gt;revents &a=
mp; POLLOUT)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
   out-&gt;rwflags |=3D EVENT_WRITE;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            out-&gt;arg =3D pos-&gt;args[i];</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            dmsg(D_EVENT_WAIT,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                 &quot;PO_WA=
IT[%d,%d] fd=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D&quot; ptr_format &qu=
ot; %s&quot;, i, j,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                 pfdp-&gt;fd, (unsigned int)pfdp-&gt;revents, out-&gt;rwfla=
gs, (ptr_type)out-&gt;arg,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                 pos-&gt;fast ? &quot;&quot; : &quot;[scalable]&quot=
;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ++ou=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ++j;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        else if (pfdp-&gt;reve=
nts)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_EVENT_E=
RRORS, &quot;Error: poll: unknown revents=3D0x%04x for fd=3D%d&quot;,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                (unsigned=
 int)pfdp-&gt;revents, pfdp-&gt;fd);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        ++pfdp;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
j;</span><br><span> }</span><br><span> </span><br><span> static struct even=
t_set *</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2392?usp=3Demail">change 2392</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Project=
: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
=
<div style=3D"display:none"> Gerrit-Change-Id: I950417b78593c5a04d94112e22c=
ae21419bdc425 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 239=
2 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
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

</body></html>
--/mUaeTmC5kM=--


--===============1015745686025229504==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1015745686025229504==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1015745686025229504==--

