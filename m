Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703BF606A332
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X0tJXgx4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CMJokeZy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SySC82uw;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Wo7QNCKO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ffsseoj0AlwReMCl41fjMNRdV0VZnfcSjY+1vsrUrHE=; b=X0tJXgx4oQHLyVcjy0d3Jwqq/i
	dRD1e8iCKCobEnT6a/gpsdOQF9IFQVSPtnbcAdVyjnWFbkZHbNGEuSCYYCTiwkTbuWOBJWXXwKTxW
	g17B5QkDpAbNazs2422c+S6LdRO/k6c1sfV+EPSc5gc03gzLaYK2UoHEXCnJxuc+OX6g=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZJg0-000000007GD-0jqv;
	Fri, 04 Dec 2026 03:09:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZJfy-000000007G4-16wx
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZriEKLiN5pwyKDjZ5UIf3Uy7FGrcQd1aQWNQZlXTen8=; b=CMJokeZy5+ELNP34iGjmx1cTLQ
 jhjxm+9KmhoQv+sQfCthqcHgbvjnuUXhVe8ycrH1bHLTci2bfDBuldItQ4kl8mmZmUwOJZM4cOXaZ
 FlEOf5qDtij1aggizGfGscaVgwnB1/99ntWxgenoMWab1XX/wS4kRZuSjI5EYc/POqdM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ZriEKLiN5pwyKDjZ5UIf3Uy7FGrcQd1aQWNQZlXTen8=; b=SySC82uwr8c6782PgAVJdEPSBH
 3bebRvr8rPPdnW4dg+wka0zUaMiB/x95FrTXfel+qifscyoEqBD/E0VFdFvFFzJsjD+YQckeWrJ+9
 WHfwKt/rFMEVnoNBxvAt1aRYCi0S+02WsbGuT9AsUQoxuL3TcF8Ig1v8gb8sc58EkVys=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZJfx-000000001CS-10B8 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:34 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1071393f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 19:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796353767; x=1796958567; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZriEKLiN5pwyKDjZ5UIf3Uy7FGrcQd1aQWNQZlXTen8=;
 b=Wo7QNCKOqTasuWCZraOqSyWeH2f5U1WHh3qhE/+di9KDuynfhh04JefVLU0JkP+gOQ
 XGDjrxEH1iBUPS2kSw8xE3UXl2hoi9aJo0UTSuQjoGF/M2dkn3r/C4KDJeQP96uz6UXq
 VWmJAO6FCSncu+XA9YeAItC20YYqIww/0mtfCEvXT+gyrMuJwKjox/Lyb0MLeYcNCgL7
 0MGbN7VqWAEkjKVtLUNDV/LSCIHF02KYfiOKciSjaiK0Hn9LzU19a9mjgs+foymCX2KY
 Sk500zS61u/+HRdE8nD/+VYb3DbQT5jDMe+KX1g8Tp0ByZaGQyNnRqSwHD7nQjyvW+jq
 QOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796353767; x=1796958567;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ZriEKLiN5pwyKDjZ5UIf3Uy7FGrcQd1aQWNQZlXTen8=;
 b=YKpGy7wZaVVwn8SzGfus+jQPQ3kLEcwO0d4+RCqNXf7PgPi6KJuHASRsG12zEwNe5R
 0qSRXgAnNQfbElreVAUGC8gpnHIOOGUhgKtpDP9dyvF30KV7945cGtJp79qz4qopIMqI
 1P0Q9E6X3xqvRdBcXOpkZTOChRMkimYgSobTClmOdIb2WcsgUIAz7hUxIeqkt9cbU9Cn
 vUdrEECKXFy5YSoUbfEvpg6n9Y5z/veL+WYLya7pjQ3JdVItyxetEtLN0LaQd4x3ueoN
 L3YjubVlZMMqDXumukD7KEriP7T0WjXP0xoAb8kb6RtVv8p1oGygNCqgbmw2LxPD1rIk
 HdnQ==
X-Gm-Message-State: APuU4Z+6q0sSC+1liUqwjspRd4K7aWvh9bkprPHRLDSfDRH83hU2KPhE
 MhlGVe8wsRXDOFH7as14mfJYUui+tvLEjDN/wUP1oMQ0wv6rDOV4PUMfI5gd8XPmkQN189+DJFf
 aBQdBUF+XlydJpEulLdc169Ggor9AUaxhoB1DUNTl9jrH7ipVw1aVoe4mm19rjZ7TdG6c
X-Gm-Gg: AZFdTZeATPO19rEc5QGtzifH0MSSdqAd7Sheg6PB4ROCWhnREqHNM+S/6Jjuw8KYKf2
 THcn4qtP2yTr4D+d/XGvMmaHvXzYuXoSMJ7atN/nBxJUAlvyrphQdvPjYOr1aNQaJQg6+8yCV6+
 SR9+MBKUcIiwlxmjtODbJLOmA6QjYqH2Li6Oj3MJvIlj8NNzc1CgMB4az1XnsHMJmy9eqNyTjaL
 OZxnLKdwkr3DWJOJtW7HlOA1n72LTIGz19pjDIxE01neuuvMcnsIyvRQwAxrKaD8hVN7wNyKdF0
 pm2htdSPgjwzrVwFZ/FZnxSPcuddTvzifqZ8lPvmecxbMmW1kEP+ejE3pyStePrckmH5AKtuBgO
 GRIFTgWttM+LNde5S9dGPs3/7qrzu4xmr7xlCdtNO4pZn5a9nAoEBAjJdegq3vm8+JJZjXOjW0+
 E6vJFvsxiJ91j4ItSvvdelkMfs/ak98c4Kw6IVw65Mr3XA7iUJoBYGCc5NEOmMItC0wnX/kQnGf
 D05nR5LyXjGU+pP+f9364l1jBvYF4bierLCk1VGBOrhZmCPpUGpUmQ23b+lZBTbUV3tOMlncWM2
 d2AOIrk8bimtgo+afmBI6AGU1dM5QYSUpe7ohnViKGd57Xxh32eev9g43CJ6TR8ycjU0P6qcb8g
 zM1uuQ5tXuu+nm4sBtA+WBBmCogtakxAjotLZCyPdzdjWyecoeVyXLJuM0LKsC/kcTBSxKt02iM
 KP2g9/6xnoUcOVS8FQ+X3JSaQ7Fyk3tBz5Zxk=
X-Received: by 2002:a05:600d:8644:10b0:4bb:85d9:156e with SMTP id
 5b1f17b1804b1-4bbeb8ac51emr6698685e9.11.1796353766640; 
 Thu, 03 Dec 2026 19:09:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb6ea33bsm9806155e9.4.2026.12.03.19.09.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 19:09:26 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 03:09:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I4637d59ed1fba450e81518766526d934cd2902b7
X-Gerrit-Change-Number: 2049
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2049?usp=email>
X-Gerrit-Commit: c67b1e59dee5c99bc31c44673af0d1bf224e2f68
In-Reply-To: <gerrit.1793094393000.I4637d59ed1fba450e81518766526d934cd2902b7@gerrit.openvpn.net>
References: <gerrit.1793094393000.I4637d59ed1fba450e81518766526d934cd2902b7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDk0MzkzMDAwLkk0NjM3ZDU5ZWQxZmJhNDUwZTgxNTE4NzY2NTI2ZDkzNGNkMjkwMmI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a21b695d0818c836bb8c010f3acc6cb24fce9cec-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZJfx-000000001CS-10B8
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi_io: replace
 TA_INITIAL with TA_INSTANCE_POST
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gianmarco De Gregori \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gianmarco@mandelbit.com, arne-openvpn@rfc2549.org,
 razvanc@mailbox.org, openvpn-devel@lists.sourceforge.net
Cc: "Gianmarco De Gregori \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6841175700912098360=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6841175700912098360==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2iTamkkPMXo="; charset=UTF-8

--2iTamkkPMXo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gianmarco De Gregori=2E=


Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to reexamine a c=
hange=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2049?=
usp=3Demail

to look at the new patch set (#4)=2E

The change is no longer =
submittable: checks~ChecksSubmitRule is unsatisfied now=2E


Change subject=
: multi_io: replace TA_INITIAL with TA_INSTANCE_POST
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi_io: replace TA_INITIAL with =
TA_INSTANCE_POST

TA_INITIAL is TA_INSTANCE_POST plus multi_tcp_set_global_=
rw_flags(),
which multi_io_post() already calls once the instance has no ou=
tput
left=2E Use TA_INSTANCE_POST for new TCP instances too and drop
TA_INI=
TIAL=2E

With UDP instances going through the state machine as well, make t=
he
MTP_NONE branch of multi_io_post() explicitly TCP only: reading the
stre=
am residual and re-arming the socket only make sense on a
connection-orient=
ed socket=2E multi_tcp_set_global_rw_flags() is then
never called on a data=
gram instance, and loses its proto check=2E

Change-Id: I4637d59ed1fba450e8=
1518766526d934cd2902b7
Signed-off-by: Gianmarco De Gregori <gianmarco@mande=
lbit=2Ecom>
---
M src/openvpn/mtcp=2Ec
M src/openvpn/multi_io=2Ec
M src/ope=
nvpn/multi_io=2Eh
3 files changed, 17 insertions(+), 27 deletions(-)


  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/49/2049/4

d=
iff --git a/src/openvpn/mtcp=2Ec b/src/openvpn/mtcp=2Ec
index d15fc22=2E=2E=
705c269 100644
--- a/src/openvpn/mtcp=2Ec
+++ b/src/openvpn/mtcp=2Ec
@@ -11=
8,11 +118,8 @@
 void
 multi_tcp_set_global_rw_flags(struct multi_context *m=
, struct multi_instance *mi)
 {
-    if (mi && !proto_is_dgram(mi->context=
=2Ec2=2Elink_sockets[0]->info=2Eproto))
-    {
-        mi->socket_set_call=
ed =3D true;
-        socket_set(mi->context=2Ec2=2Elink_sockets[0], m->mul=
ti_io->es,
-                   mbuf_defined(mi->tcp_link_out_deferred) ? EV=
ENT_WRITE : EVENT_READ, &mi->ev_arg,
-                   &mi->tcp_rwflags);=

-    }
+    mi->socket_set_called =3D true;
+    socket_set(mi->context=2E=
c2=2Elink_sockets[0], m->multi_io->es,
+               mbuf_defined(mi->tcp=
_link_out_deferred) ? EVENT_WRITE : EVENT_READ, &mi->ev_arg,
+             =
  &mi->tcp_rwflags);
 }
diff --git a/src/openvpn/multi_io=2Ec b/src/openvpn=
/multi_io=2Ec
index b1315b3=2E=2E33fab46 100644
--- a/src/openvpn/multi_io=
=2Ec
+++ b/src/openvpn/multi_io=2Ec
@@ -76,9 +76,6 @@
         case TA_TUN_=
WRITE:
             return "TA_TUN_WRITE";
 
-        case TA_INITIAL:
-   =
         return "TA_INITIAL";
-
         case TA_TIMEOUT:
             retu=
rn "TA_TIMEOUT";
 
@@ -459,12 +456,6 @@
             multi_io_write_link(m,=
 mi, true, mpp_flags);
             break;
 
-        case TA_INITIAL:
-   =
         ASSERT(mi);
-            multi_tcp_set_global_rw_flags(m, mi);
-  =
          multi_process_post(m, mi, mpp_flags);
-            break;
-
     =
    case TA_INSTANCE_POST:
             ASSERT(mi);
             multi_proc=
ess_post(m, mi, mpp_flags);
@@ -510,13 +501,16 @@
             break;
 
   =
      case MTP_NONE:
-            if (mi && sockets_read_residual(c))
+    =
        if (mi && link_socket_connection_oriented(mi->context=2Ec2=2Elink_s=
ockets[0]))
             {
-                newaction =3D TA_SOCKET_READ_RE=
SIDUAL;
-            }
-            else
-            {
-                mu=
lti_tcp_set_global_rw_flags(m, mi);
+                if (sockets_read_resid=
ual(c))
+                {
+                    newaction =3D TA_SOCKET_REA=
D_RESIDUAL;
+                }
+                else
+                {
+  =
                  multi_tcp_set_global_rw_flags(m, mi);
+                }
=
             }
             break;
 
@@ -588,7 +582,7 @@
                  =
        * before returning to the main loop=2E */
                         =
if (mi)
                         {
-                            multi_io_ac=
tion(m, mi, NULL, TA_INITIAL, false);
+                            multi_io=
_action(m, mi, NULL, TA_INSTANCE_POST, false);
                         }
 =
                    }
                     else if (e->rwflags & EVENT_READ=
)
diff --git a/src/openvpn/multi_io=2Eh b/src/openvpn/multi_io=2Eh
index 59=
1225c=2E=2Ee178240 100644
--- a/src/openvpn/multi_io=2Eh
+++ b/src/openvpn/=
multi_io=2Eh
@@ -41,10 +41,9 @@
 #define TA_SOCKET_WRITE_DEFERRED 5
 #defin=
e TA_TUN_READ              6
 #define TA_TUN_WRITE             7
-#define T=
A_INITIAL               8
-#define TA_TIMEOUT               9
-#define TA_T=
UN_WRITE_TIMEOUT     10
-#define TA_INSTANCE_POST         11
+#define TA_TI=
MEOUT               8
+#define TA_TUN_WRITE_TIMEOUT     9
+#define TA_INSTA=
NCE_POST         10
 
 /*
  * I/O state and events tracker

-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2049?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: open=
vpn
Gerrit-Branch: master
Gerrit-Change-Id: I4637d59ed1fba450e81518766526d9=
34cd2902b7
Gerrit-Change-Number: 2049
Gerrit-PatchSet: 4
Gerrit-Owner: Gian=
marco De Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>

--2iTamkkPMXo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gianmarco De Gregori=2E </p>
<p>Gianmar=
co De Gregori <strong>uploaded patch set #4</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2049?usp=3Demail">V=
iew Change</a></p><p>The change is no longer submittable: checks~ChecksSubm=
itRule is unsatisfied now=2E</p><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">multi_io: replace TA_INITIAL =
with TA_INSTANCE_POST<br><br>TA_INITIAL is TA_INSTANCE_POST plus multi_tcp_=
set_global_rw_flags(),<br>which multi_io_post() already calls once the inst=
ance has no output<br>left=2E Use TA_INSTANCE_POST for new TCP instances to=
o and drop<br>TA_INITIAL=2E<br><br>With UDP instances going through the sta=
te machine as well, make the<br>MTP_NONE branch of multi_io_post() explicit=
ly TCP only: reading the<br>stream residual and re-arming the socket only m=
ake sense on a<br>connection-oriented socket=2E multi_tcp_set_global_rw_fla=
gs() is then<br>never called on a datagram instance, and loses its proto ch=
eck=2E<br><br>Change-Id: I4637d59ed1fba450e81518766526d934cd2902b7<br>Signe=
d-off-by: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt;<br>---<br>=
M src/openvpn/mtcp=2Ec<br>M src/openvpn/multi_io=2Ec<br>M src/openvpn/multi=
_io=2Eh<br>3 files changed, 17 insertions(+), 27 deletions(-)<br><br></pre>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/49/2049/4</pre><pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/src/openvpn/mtcp=2Ec b/src/openvpn/mtcp=
=2Ec</span><br><span>index d15fc22=2E=2E705c269 100644</span><br><span>--- =
a/src/openvpn/mtcp=2Ec</span><br><span>+++ b/src/openvpn/mtcp=2Ec</span><br=
><span>@@ -118,11 +118,8 @@</span><br><span> void</span><br><span> multi_tc=
p_set_global_rw_flags(struct multi_context *m, struct multi_instance *mi)</=
span><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
if (mi &amp;&amp; !proto_is_dgram(mi-&gt;context=2Ec2=2Elink_sockets[0]-&gt=
;info=2Eproto))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        mi-&gt;socket_=
set_called =3D true;</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       socket_set(mi-&gt;context=2Ec2=2Elink_sockets[0], m-&gt;multi_io-&gt=
;es,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                 =
  mbuf_defined(mi-&gt;tcp_link_out_deferred) ? EVENT_WRITE : EVENT_READ, &a=
mp;mi-&gt;ev_arg,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
               &amp;mi-&gt;tcp_rwflags);</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    mi-&gt;socket_set_called =3D true;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    socket_set(mi-&gt;context=2Ec2=2Elink_sockets[0=
], m-&gt;multi_io-&gt;es,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+               mbuf_defined(mi-&gt;tcp_link_out_deferred) ? EVENT_WRI=
TE : EVENT_READ, &amp;mi-&gt;ev_arg,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+               &amp;mi-&gt;tcp_rwflags);</span><br><span> =
}</span><br><span>diff --git a/src/openvpn/multi_io=2Ec b/src/openvpn/multi=
_io=2Ec</span><br><span>index b1315b3=2E=2E33fab46 100644</span><br><span>-=
-- a/src/openvpn/multi_io=2Ec</span><br><span>+++ b/src/openvpn/multi_io=2E=
c</span><br><span>@@ -76,9 +76,6 @@</span><br><span>         case TA_TUN_WR=
ITE:</span><br><span>             return &quot;TA_TUN_WRITE&quot;;</span><b=
r><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-        case=
 TA_INITIAL:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   return &quot;TA_INITIAL&quot;;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span>         case TA_TIMEOUT:</span><br><span>    =
         return &quot;TA_TIMEOUT&quot;;</span><br><span> </span><br><span>@=
@ -459,12 +456,6 @@</span><br><span>             multi_io_write_link(m, mi,=
 true, mpp_flags);</span><br><span>             break;</span><br><span> </s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-        case TA_INITIAL:=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            ASSERT(mi=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            multi_t=
cp_set_global_rw_flags(m, mi);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-            multi_process_post(m, mi, mpp_flags);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-            break;</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-</span><br><span>         case TA_INSTANC=
E_POST:</span><br><span>             ASSERT(mi);</span><br><span>          =
   multi_process_post(m, mi, mpp_flags);</span><br><span>@@ -510,13 +501,16=
 @@</span><br><span>             break;</span><br><span> </span><br><span> =
        case MTP_NONE:</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            if (mi &amp;&amp; sockets_read_residual(c))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+            if (mi &amp;&amp; link_soc=
ket_connection_oriented(mi-&gt;context=2Ec2=2Elink_sockets[0]))</span><br><=
span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
              newaction =3D TA_SOCKET_READ_RESIDUAL;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            else</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                multi_tcp_set_global_rw_flags(m, mi);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                if (sockets_re=
ad_residual(c))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
              newaction =3D TA_SOCKET_READ_RESIDUAL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                else</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                    multi_tcp_set_global_=
rw_flags(m, mi);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
             }</span><br><span>             }</span><br><span>             =
break;</span><br><span> </span><br><span>@@ -588,7 +582,7 @@</span><br><spa=
n>                          * before returning to the main loop=2E */</span=
><br><span>                         if (mi)</span><br><span>               =
          {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
                  multi_io_action(m, mi, NULL, TA_INITIAL, false);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                            =
multi_io_action(m, mi, NULL, TA_INSTANCE_POST, false);</span><br><span>    =
                     }</span><br><span>                     }</span><br><sp=
an>                     else if (e-&gt;rwflags &amp; EVENT_READ)</span><br>=
<span>diff --git a/src/openvpn/multi_io=2Eh b/src/openvpn/multi_io=2Eh</spa=
n><br><span>index 591225c=2E=2Ee178240 100644</span><br><span>--- a/src/ope=
nvpn/multi_io=2Eh</span><br><span>+++ b/src/openvpn/multi_io=2Eh</span><br>=
<span>@@ -41,10 +41,9 @@</span><br><span> #define TA_SOCKET_WRITE_DEFERRED =
5</span><br><span> #define TA_TUN_READ              6</span><br><span> #def=
ine TA_TUN_WRITE             7</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-#define TA_INITIAL               8</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-#define TA_TIMEOUT               9</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-#define TA_TUN_WRITE_TIMEOUT     10</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-#define TA_INSTANCE_POST  =
       11</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define TA=
_TIMEOUT               8</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#define TA_TUN_WRITE_TIMEOUT     9</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#define TA_INSTANCE_POST         10</span><br><span> </=
span><br><span> /*</span><br><span>  * I/O state and events tracker</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2049?usp=3Demail">change 2049</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2049?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I4637d59ed1fba450e81518766526d934cd290=
2b7 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2049 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&g=
t; </div>

</body></html>
--2iTamkkPMXo=--


--===============6841175700912098360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6841175700912098360==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6841175700912098360==--

