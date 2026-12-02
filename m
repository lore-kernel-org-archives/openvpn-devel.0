Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A430606A327
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q34QKrEi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kdBBXUY+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V+HVoK00;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VLBfN8xI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=GeJYOPAMyjQHJLe5dBFjLCvCTDDXp4YcwWyHvDjx5Yw=; b=Q34QKrEiyuyk3lN6v+KlYZWUJ7
	f3Tx6zL3WXxVX2iDnYFxV1SU7NRHO+o4JYgHgoI6LzqvoT4cIp7iHXpx/aUZPwrSvzymteTbll4kT
	iSZwv4ZgUMnJdL/0yoMnrv8j6P4Tgg0izzoFmnaMV1I5L3RlE1+ncBbIKHhkaTCWcpBI=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYlou-000000001us-3f5y;
	Wed, 02 Dec 2026 15:00:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYlot-000000001uf-3kqp
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5HnRaXo9AHRxvcluG3aCNjuwXMa3Cvo7JqKQZRTTawo=; b=kdBBXUY+dqKd/jJDBbhcpjwKym
 OymKuy8jWP/XaajE9AMed/2EeEg1l/t8XYZweJqD2e+v2GjWxgOf8fpDytxf8N0HH2+pMRLjIeEao
 K4jBqFNrDiEPI97H6kr/0JToMlT0v45N47In8rVH5rpnN8G4sBt/oYRTBxZywfexWD/k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5HnRaXo9AHRxvcluG3aCNjuwXMa3Cvo7JqKQZRTTawo=; b=V+HVoK00dIff/KOE+T3t2kO2mX
 8geSfMmJlxBl/7yp7qG3USrS1Xvn9YFmaS65yRBRCN7ISB1U1wF+tIiOz8X/SjXdCqhk6Va21w7tV
 L/ggx7ECUtl5KMKha+xX/0jFo0Ei99OiAb3Jc1vG4xOjUROIAdpHOiKvuMASboXTBrwc=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYlos-000000000Yf-1m0Z for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 15:00:31 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so102518255e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 07:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796223624; x=1796828424; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5HnRaXo9AHRxvcluG3aCNjuwXMa3Cvo7JqKQZRTTawo=;
 b=VLBfN8xIj7yyDmR3PC/+etjgF90S3rkqrfM5LH0Faqa0eBD9CUxpagvw6sevn5FSIQ
 w7obrEc+gpbeU/5j8vXK+vGA3/WbLs3lB5lJdFAbmMz9bpUB8nkX40hO8LhAypIyJzoH
 qZgUt0vqzEYqMVZVCeUblAkxswjAcHGKKhqLl30x3QgvqGTjeWt3G55iH+uhBHTYTXzd
 fw0/6DwBiaNuIyS0+nai+r8f2KGDd8K2cf9bAp9FckEOM1XjUJml0oJeyYZuZrI1ANLX
 XVjob/f6jh5uR+H5eIDYJ9WkG8fCcRY9UZCPuW2TDJuQDwjcBQaa1CeShXggfzyvZB+G
 r/rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796223624; x=1796828424;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5HnRaXo9AHRxvcluG3aCNjuwXMa3Cvo7JqKQZRTTawo=;
 b=W0lVztSI57hkMarOIgHSn7+/tmp+xSaEztXUZ+RAoR+CLDZ7IKl7c/vkxxuI1MNZ0t
 n/f54+ThwVafgqtpX2J/cyaVPHf4+hcAyl1+1ClKcy74syhnvMcrVqMR1CcCqncabAnd
 HHJxLXEOSOf2oFCaydPJPD0jyExpY7f5u7bTsCdWxSsFa/5Q75Ul55IWDUCO5kb7myeK
 H0kEsir7dDS69n1Jm1okUb4lJ/2K0kJ6SGwu6jv4bxCPItEDBfpwD+ApZZHwyPHyeCcQ
 GA4d+R6zOvPcr97Qt8sylKeBeXXFPNtSnYXUj8nD6ye9zuEU8P1gc2MnP9jD9h2CnZIq
 Cg+w==
X-Gm-Message-State: APuU4Z8dNwHy9Zx3/GxXZA3mAbK3o55Jmzs4mmrC4ylkH4RdhYWt5xVV
 ljvuudWE0e1lsVveBW9ot8CqVW321cviVqstP/bI3RylGgmFVNmm4daQSQVssHwtbrdctMeroCh
 i9oMl6BIN6LaR47rSUUR2BLvT9ejd4a3NAw7M2/gllw+Vc8/vwqfSGKGRk8EnjNn9D1ZckiIYz5
 ek0zpa5A==
X-Gm-Gg: AZFdTZdNxDV1m+Bma8rPqH4iRE5iqC1bsEeDj+qTdjbXHFoVh+CRQTWMCaRBbZDb6ie
 1/ilrI4m+Ksex5unOQFZhSH2VGxR+AFjoAV7tBcAnvoxkaxq8aKZl+LAyPpI+9CL78mCntTAiGO
 mXLDB65liP39vR5IrOcQdzgj/vxF/nAWVlkRzGb0iaj+M49GdadPqTsGNYePORFeoA7BzdRxNAC
 RXGw68g1fusiyszH4iHV6LzG279eM/5I08vRg3asi0wkOHLe6SYhFUojbbmiP3WgQ/x7k8HEGun
 x+jkG7wonlHu2YuVY4JtYhxFKjiXmTvQr9TV1QaZXLCCifSTqay7FV25KinmTeIT/10BThZoi68
 RFI0oT9X7051Zp4I2+habkq4wpHYHDlIwI9xOgaO1pr4/Xobr6mZGmu4uTig1Y4ZeXtwJZnjLQ5
 XI7/CGdnTzvwbVWBCFtAUYQHTPMM7Aw6zXE72J+V4cTu3jghV9Mp78bTCzM4H7N+SuFpstMCRxw
 WqHC1SA2Tko2bZS1yBbxBd2QSFnmpyAROVVhEfxQji6t8F/zRxK8QecCl7ZONXEz15Ejx7haXga
 KqxR4mxh+X6lvJ9gJ2A8L6U65DrQBmIizhJkCROwlSM94DSWAGvhRW1h3RmJvjm/UMldD+NXb8Y
 /Cr/+bie+pgJjUxuLJZn+g6FpBeimly7yRiFV6x98llZqMH+swh/My4x3DharHWRwbVb+XCNYpf
 SzIg3mKLUE+3kalQ==
X-Received: by 2002:a05:600c:4e87:b0:4a3:59c9:a758 with SMTP id
 5b1f17b1804b1-4bb88922c81mr798410775e9.32.1796223622915; 
 Wed, 02 Dec 2026 07:00:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884911e3sm1359356085e9.6.2026.12.02.07.00.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 07:00:22 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 15:00:22 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425
X-Gerrit-Change-Number: 2392
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2392?usp=email>
X-Gerrit-Commit: efe8c1c9cb397225018c41715edf141fac8a7e21
References: <gerrit.1796223614000.I950417b78593c5a04d94112e22cae21419bdc425@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjIzNjE0MDAwLkk5NTA0MTdiNzg1OTNjNWEwNGQ5NDExMmUyMmNhZTIxNDE5YmRjNDI1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d2843b525e07ec9a314918de912abd6ff20652b0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYlos-000000000Yf-1m0Z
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1201240091720558240=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1201240091720558240==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ZHxgyfeWTuI="; charset=UTF-8

--ZHxgyfeWTuI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2392?usp=3Demail

to review the following change=2E
=


Change subject: event: clean up function po_wait
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

event: clean up function po_wait

- A=
dd early return to remove one level of indentation
- Fix various cast issue=
s, adding required ones and
  removing superfluous ones

Change-Id: I950417=
b78593c5a04d94112e22cae21419bdc425
Signed-off-by: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>
---
M src/openvpn/event=2Ec
1 file changed, 36 insertion=
s(+), 37 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/92/2392/1

diff --git a/src/openvpn/event=2Ec b/src/openvp=
n/event=2Ec
index 06df285=2E=2Ed083085 100644
--- a/src/openvpn/event=2Ec
+=
++ b/src/openvpn/event=2Ec
@@ -835,47 +835,46 @@
 po_wait(struct event_set =
*es, const struct timeval *tv, struct event_set_return *out, int outlen)
 {=

     struct po_set *pos =3D (struct po_set *)es;
-    int stat;
 
-    sta=
t =3D poll(pos->events, pos->n_events, tv_to_ms_timeout(tv));
-
+    ASSERT=
(pos->n_events >=3D 0);
+    int stat =3D poll(pos->events, (nfds_t)pos->n_=
events, tv_to_ms_timeout(tv));
     ASSERT(stat <=3D pos->n_events);
-
-   =
 if (stat > 0)
+    if (stat < 0)
     {
-        int i, j =3D 0;
-        =
const struct pollfd *pfdp =3D pos->events;
-        for (i =3D 0; i < pos->=
n_events && j < outlen; ++i)
-        {
-            if (pfdp->revents & (P=
OLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))
-            {
-           =
     out->rwflags =3D 0;
-                if (pfdp->revents & (POLLIN | POL=
LPRI | POLLERR | POLLHUP))
-                {
-                    out->rwf=
lags |=3D EVENT_READ;
-                }
-                if (pfdp->revents=
 & POLLOUT)
-                {
-                    out->rwflags |=3D EVENT=
_WRITE;
-                }
-                out->arg =3D pos->args[i];
-   =
             dmsg(D_EVENT_WAIT,
-                     "PO_WAIT[%d,%d] fd=3D=
%d rev=3D0x%08x rwflags=3D0x%04x arg=3D" ptr_format " %s", i, j,
-         =
            pfdp->fd, pfdp->revents, out->rwflags, (ptr_type)out->arg,
-   =
                  pos->fast ? "" : "[scalable]");
-                ++out;
-=
                ++j;
-            }
-            else if (pfdp->revents)
- =
           {
-                msg(D_EVENT_ERRORS, "Error: poll: unknown rev=
ents=3D0x%04x for fd=3D%d",
-                    (unsigned int)pfdp->revent=
s, pfdp->fd);
-            }
-            ++pfdp;
-        }
-        retur=
n j;
+        return stat;
     }
-    return stat;
+
+    int j =3D 0;
+  =
  const struct pollfd *pfdp =3D pos->events;
+    for (int i =3D 0; i < pos=
->n_events && j < outlen; ++i)
+    {
+        if (pfdp->revents & (POLLIN =
| POLLPRI | POLLERR | POLLHUP | POLLOUT))
+        {
+            out->rwfl=
ags =3D 0;
+            if (pfdp->revents & (POLLIN | POLLPRI | POLLERR | P=
OLLHUP))
+            {
+                out->rwflags |=3D EVENT_READ;
+   =
         }
+            if (pfdp->revents & POLLOUT)
+            {
+      =
          out->rwflags |=3D EVENT_WRITE;
+            }
+            out->a=
rg =3D pos->args[i];
+            dmsg(D_EVENT_WAIT,
+                 "PO_=
WAIT[%d,%d] fd=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D" ptr_format " %s",=
 i, j,
+                 pfdp->fd, pfdp->revents, out->rwflags, (ptr_type)o=
ut->arg,
+                 pos->fast ? "" : "[scalable]");
+            ++o=
ut;
+            ++j;
+        }
+        else if (pfdp->revents)
+        =
{
+            msg(D_EVENT_ERRORS, "Error: poll: unknown revents=3D0x%04x f=
or fd=3D%d",
+                pfdp->revents, pfdp->fd);
+        }
+       =
 ++pfdp;
+    }
+    return j;
 }
 
 static struct event_set *

-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I950417b78593c5a04d94112e22=
cae21419bdc425
Gerrit-Change-Number: 2392
Gerrit-PatchSet: 1
Gerrit-Owner: =
Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--ZHxgyfeWTuI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2392?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">event: clean up function po_wait<br><br>- Add early return=
 to remove one level of indentation<br>- Fix various cast issues, adding re=
quired ones and<br>  removing superfluous ones<br><br>Change-Id: I950417b78=
593c5a04d94112e22cae21419bdc425<br>Signed-off-by: Frank Lichtenheld &lt;fra=
nk@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/event=2Ec<br>1 file change=
d, 36 insertions(+), 37 deletions(-)<br><br></pre><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/92/2392/1</pre><pre s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>dif=
f --git a/src/openvpn/event=2Ec b/src/openvpn/event=2Ec</span><br><span>ind=
ex 06df285=2E=2Ed083085 100644</span><br><span>--- a/src/openvpn/event=2Ec<=
/span><br><span>+++ b/src/openvpn/event=2Ec</span><br><span>@@ -835,47 +835=
,46 @@</span><br><span> po_wait(struct event_set *es, const struct timeval =
*tv, struct event_set_return *out, int outlen)</span><br><span> {</span><br=
><span>     struct po_set *pos =3D (struct po_set *)es;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-    int stat;</span><br><span> </span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-    stat =3D poll(pos-&gt;event=
s, pos-&gt;n_events, tv_to_ms_timeout(tv));</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    ASSERT(pos-&gt;n_events &gt;=3D 0);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    int stat =3D poll(pos-&gt;events, (nfds_t)pos-&g=
t;n_events, tv_to_ms_timeout(tv));</span><br><span>     ASSERT(stat &lt;=3D=
 pos-&gt;n_events);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (stat &gt; 0)</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (stat &lt; 0)</=
span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
        int i, j =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-        const struct pollfd *pfdp =3D pos-&gt;events;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        for (i =3D 0; i &lt; pos-&gt;n_ev=
ents &amp;&amp; j &lt; outlen; ++i)</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-            if (pfdp-&gt;revents &amp; (POLLIN | POLLPRI | POLLERR | POLL=
HUP | POLLOUT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
      {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-              =
  out-&gt;rwflags =3D 0;</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                if (pfdp-&gt;revents &amp; (POLLIN | POLLPRI | POLLERR |=
 POLLHUP))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-           =
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-               =
     out-&gt;rwflags |=3D EVENT_READ;</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-                }</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                if (pfdp-&gt;revents &amp; POLLOUT)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-                {</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                    out-&gt;rwflags |=
=3D EVENT_WRITE;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
           }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
       out-&gt;arg =3D pos-&gt;args[i];</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-                dmsg(D_EVENT_WAIT,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                     &quot;PO_WAIT[%d,%d] f=
d=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D&quot; ptr_format &quot; %s&quot=
;, i, j,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
        pfdp-&gt;fd, pfdp-&gt;revents, out-&gt;rwflags, (ptr_type)out-&gt;a=
rg,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                  =
   pos-&gt;fast ? &quot;&quot; : &quot;[scalable]&quot;);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                ++out;</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                ++j;</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            else if (pfdp-&gt;revents)</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                msg(D_EVENT_ERRORS, &q=
uot;Error: poll: unknown revents=3D0x%04x for fd=3D%d&quot;,</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                    (unsigned int)pf=
dp-&gt;revents, pfdp-&gt;fd);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            ++pfdp;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
      }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return=
 j;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        return s=
tat;</span><br><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    return stat;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int j =3D 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const struct po=
llfd *pfdp =3D pos-&gt;events;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    for (int i =3D 0; i &lt; pos-&gt;n_events &amp;&amp; j &lt; =
outlen; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (pfdp-&gt;=
revents &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP | POLLOUT))</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            out-&gt;rwflags =3D 0;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            if (pfdp-&gt;r=
events &amp; (POLLIN | POLLPRI | POLLERR | POLLHUP))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                out-&gt;rwflags |=3D EVENT_READ=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (pfdp-&gt=
;revents &amp; POLLOUT)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              out-&gt;rwflags |=3D EVENT_WRITE;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            out-&gt;arg =3D pos-&gt;args[i];</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            dmsg(D_EVENT_WAI=
T,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
&quot;PO_WAIT[%d,%d] fd=3D%d rev=3D0x%08x rwflags=3D0x%04x arg=3D&quot; ptr=
_format &quot; %s&quot;, i, j,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                 pfdp-&gt;fd, pfdp-&gt;revents, out-&gt;rwflags,=
 (ptr_type)out-&gt;arg,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                 pos-&gt;fast ? &quot;&quot; : &quot;[scalable]&quot;);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ++out;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            ++j;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        else if (pfdp-&gt;revents=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_EVENT_ERRO=
RS, &quot;Error: poll: unknown revents=3D0x%04x for fd=3D%d&quot;,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                pfdp-&gt;rev=
ents, pfdp-&gt;fd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        ++=
pfdp;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    return j;</span><br><spa=
n> }</span><br><span> </span><br><span> static struct event_set *</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2392?usp=3Demail">change 2392</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2392?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I950417b78593c5a04d94112e22cae21419bdc425 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2392 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>

</body></html>
--ZHxgyfeWTuI=--


--===============1201240091720558240==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1201240091720558240==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1201240091720558240==--

