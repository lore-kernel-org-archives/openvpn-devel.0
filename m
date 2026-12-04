Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7136E606A333
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=W8BY5Fro;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MFD4xq4T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=kMYmyUoh;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bIeyx+D8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Av8T7rgdGJnUUZ59UOeYZY6S9vKLW/bFc88j9T6ODk=; b=W8BY5Frohk9xFc6aW/Cy1qOXpJ
	GPRX40jsbDxBT1MV9ggXvPremNylgh4LzS+5st7GQLsgoT6XVkgJ18t4PMWGr23vOIWLo2NkBN19K
	Y2MC3vuGSIu+5ASASISKE4E4AQA9yCtZZ3PUJslgRo91JYRwhB7cMogQ/sfxU1hxk2Rs=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZJg0-000000003U8-0XBz;
	Fri, 04 Dec 2026 03:09:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZJfx-000000003U1-3UIg
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u85a3+g54c5GWkqfucEezqGaxLpISO+TT3q/rOq1zH8=; b=MFD4xq4ThEnsoxexrBams4ekDt
 3ibrXrGZfpJ0ctCoOgIsLMf8pADe/RTaxyus+tiwmSYp6qw9jsaZb27+1qV8LsRANPn+p0y2SIsGH
 9pnGiqbtovNc3kSM9fO4AdMKET5fbkBoLFnYd0piFdoI9yUU2pU6rSqdQOTiIgay57MQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u85a3+g54c5GWkqfucEezqGaxLpISO+TT3q/rOq1zH8=; b=kMYmyUohgf9s4daOK4sYOSRUax
 scD7jdMuU4xT+3pQcdO0SLWrLnVImhJxu94tIC/jPosn0AhnJJAui8uOX5cIuuCllgC4ShAZ5hP4Y
 O8didn3BaCd2wadIKjvC6LJp14uW/V0BkDOGEY6qusWTbAsvjlbY6qXEOVjyYdwBOZss=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZJfv-0000000030i-2SxI for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:33 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so4404125e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 19:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796353765; x=1796958565; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u85a3+g54c5GWkqfucEezqGaxLpISO+TT3q/rOq1zH8=;
 b=bIeyx+D8eV3BFynASf7lWboM5fJt5tZsWLrEerdcQYaO4PktRQHtB7BdAu0HL026ak
 uGzkeXnqf24ldOXScPyU4NyQaTaxc7pkDWE/CvusfQaPEipF5G0B33VcAouhnDjsNTm0
 1j8EecriqJbPqqqwwU0OVzey1heNmYY5OIDptYCAwQIZObqZH8iM4ptpgnZWN+jZQ0ma
 G7MmgVsdp+PixI7duAHaJnPjmTCbuVfnGFNdtuEYBOAOL4cgYP9Sl+fGUXH80CKr/ql0
 EXV8Jhj/XEXZI0kPVsqvD4nkYKvEmWP5PBtmpBHpwYAcZtH71fRs3k9sEXRXSKrasLeG
 Fz3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796353765; x=1796958565;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=u85a3+g54c5GWkqfucEezqGaxLpISO+TT3q/rOq1zH8=;
 b=Tvvq/HpYVk79KJuvaXmRAMUIZ+edl9fUlJKqCpaagZuYL6VFWubXIKE48H7KR0oNrQ
 Bg/e23B32vdWMG/DstHJrioJLJOeGzf1iWp/Pvn5+Cm62nUoRvKgxUCo0PuGlDUtrtdG
 MD1KyUyQmy2RPBjf/8rpVi0ZmPX7dgLCQC25FBflqUYQrAqMLjcMSSs22EViI9U6l7BM
 /fOeBXArYVzJjDH05sHvG/gcKOkBMSIQiNvBexzhshPDiVWPDvhVZbFnQerzzcKxW/kG
 QeKB3hUCUnDVzg/8CNpu7+KHeyLDB2/VugxAwrxC+4Q8vXBdhmkrNHJwHm/8SF1kFNfa
 NdwA==
X-Gm-Message-State: APuU4Z/5BDxm827+25MPfFzIgyD22bQn0O7NR2IZqMbOTEW2RaABgmvh
 fT4fTCwgYkrta9/F+0hkD1fzxBPrDLe5LHfhcQVzid8V6tyOqZjhVWuyGBj47FJsdNrj/4GKMC0
 4p+nk1KzmIfMQHjxJGwjr+ZNZK2drt4uFuWPsBDNwErjXZhyHGO6nq5OiG8cvJMCpx0pk
X-Gm-Gg: AZFdTZeb58uNustmqTpLh8e1Beq98dss9oPRUSk5vS8RPUkPFZULwilTqIJI+Vh9jQt
 tbf40OoXGbLfKN3PnK0Bq4hUsqjFdBNd5z7+lwOc4g86xOs7e5xvXa+S16g0nvpmRI1Amir+j68
 hRk/kIxKTUIxACM8SXGMlDtfafnhePb19qnahEbZyAYvXYeWlFYbxpz+UQ/Gbz2s3bZmShCKObF
 fQY5P7i4ZTy+CU+sEmG8rLUjwgTwDh6G9aiHD+vZzEyjf65mBSf63DIacStxdCtR7HVaGtNwKAq
 5fq488SPCA2SHwnOhHYE2bxGn+9Bf29rlPhztw0942/1zw2MHVBZ2JUviIsQuYVXk7x4PXLDbY4
 w7LtGb0oNtS2GVijCQlLao1uhVmsEy4ZKSAoUL81kL3aCwVUZH0jw75gAULRRWNinnhfjMstUni
 JJxYjP+qyKYZNddRsWBsxuGaydWj9awX5QX0WBGA0ZjlYQtg5KiqP0ywIPli41zkBbb5aLil7fd
 Q7Ck/86ygm6TAgpiuxHJG1d3zqrZpTuU056WuMYScY1J1JSdAcPi8GP8HCgd9TD6uT7pRDcQGoA
 Dk2Hl1FrMgf2grLr5XAJ2WikbksJR9VSvP10Z9qoQ/aTObP7F215K1hj2mI3/xm4CsErVgFC54g
 5l8UkpPOzPWWlIBGJpxfsNAfCS086LGVt6JV0eKUJtrGnxlmsFpcH/FygTa/bOZkJpCSXFN7IE3
 rZwJkcCEIl1LeSVw==
X-Received: by 2002:a05:600c:3144:b0:4bb:6a78:7c42 with SMTP id
 5b1f17b1804b1-4bbeb6ee0aemr11046845e9.1.1796353764806; 
 Thu, 03 Dec 2026 19:09:24 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe003108asm116603465e9.1.2026.12.03.19.09.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 19:09:24 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 03:09:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ia7a31ff1c3792104101cb2e828be3b7fd8f44156
X-Gerrit-Change-Number: 2046
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2046?usp=email>
X-Gerrit-Commit: 8ba6fb0b0b0bf0fee71376994563b29cb3df500d
In-Reply-To: <gerrit.1793094393000.Ia7a31ff1c3792104101cb2e828be3b7fd8f44156@gerrit.openvpn.net>
References: <gerrit.1793094393000.Ia7a31ff1c3792104101cb2e828be3b7fd8f44156@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDk0MzkzMDAwLklhN2EzMWZmMWMzNzkyMTA0MTAxY2IyZTgyOGJlM2I3ZmQ4ZjQ0MTU2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <07b63fda246cc87997770e334df4c2023cecd0bd-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZJfv-0000000030i-2SxI
Subject: [Openvpn-devel] [M] Change in openvpn[master]: multi_io: dispatch
 UDP events through TA_SOCKET_READ/TA_SOCKET_WRITE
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
Content-Type: multipart/mixed; boundary="===============7156134271153997567=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7156134271153997567==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="lIRQ6xf0p5s="; charset=UTF-8

--lIRQ6xf0p5s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gianmarco De Gregori=2E=


Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to reexamine a c=
hange=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2046?=
usp=3Demail

to look at the new patch set (#4)=2E

The change is no longer =
submittable: checks~ChecksSubmitRule is unsatisfied now=2E


Change subject=
: multi_io: dispatch UDP events through TA_SOCKET_READ/TA_SOCKET_WRITE
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi_io: dispat=
ch UDP events through TA_SOCKET_READ/TA_SOCKET_WRITE

UDP socket events wer=
e handled by multi_process_io_udp() outside the
multi_io_action() state mac=
hine and re-entered it via TA_INITIAL,
running multi_process_post() twice=
=2E

Dispatch them as TA_SOCKET_READ, with mi =3D=3D NULL and the socket pa=
ssed
explicitly, and TA_SOCKET_WRITE, so that pending output is flushed
wit=
hin the same event=2E Drop multi_process_io_udp(); multi_io_send_link()
has=
 no caller left outside multi_io=2Ec and becomes static=2E

TA_SOCKET_WRITE=
 fell back to the bcast/c2c queue when there was no
pending instance, and o=
nly the queue drain at the end of
multi_io_process_io() relied on that=2E A=
 UDP EVENT_WRITE would now reach
the fallback too and write a queued packet=
, possibly for a TCP instance,
outside the drain=2E Let the drain extract t=
he packets itself with
multi_get_queue(), and make TA_SOCKET_WRITE write on=
ly output that is
already prepared: the pending instance's, or else that of=
 mi=2E

Change-Id: Ia7a31ff1c3792104101cb2e828be3b7fd8f44156
Signed-off-by:=
 Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
---
M src/openvpn/mudp=2E=
c
M src/openvpn/mudp=2Eh
M src/openvpn/multi=2Ec
M src/openvpn/multi_io=2Ec=

M src/openvpn/multi_io=2Eh
5 files changed, 59 insertions(+), 87 deletions=
(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/46=
/2046/4

diff --git a/src/openvpn/mudp=2Ec b/src/openvpn/mudp=2Ec
index 0e1=
e21d=2E=2E7249102 100644
--- a/src/openvpn/mudp=2Ec
+++ b/src/openvpn/mudp=
=2Ec
@@ -29,7 +29,6 @@
 #include "multi=2Eh"
 #include <inttypes=2Eh>
 #inc=
lude "forward=2Eh"
-#include "multi_io=2Eh"
 
 #include "memdbg=2Eh"
 #incl=
ude "ssl_pkt=2Eh"
@@ -462,39 +461,3 @@
     ASSERT(!(mi && mi->halt));
    =
 return mi;
 }
-
-/*
- * Send a packet to UDP socket=2E
- */
-static inline=
 void
-multi_process_outgoing_link(struct multi_context *m, const unsigned =
int mpp_flags)
-{
-    if (m->pending)
-    {
-        multi_io_send_link(m=
, m->pending, mpp_flags);
-    }
-}
-
-/*
- * Process a UDP socket event=2E=

- */
-void
-multi_process_io_udp(struct multi_context *m, struct link_sock=
et *sock, unsigned int rwflags)
-{
-    const unsigned int mpp_flags =3D (M=
PP_PRE_SELECT | MPP_CLOSE_ON_SIGNAL);
-
-    /* UDP port ready to accept wr=
ite */
-    if (rwflags & SOCKET_WRITE)
-    {
-        multi_process_outgo=
ing_link(m, mpp_flags);
-    }
-    /* Incoming data on UDP port */
-    el=
se if (rwflags & SOCKET_READ)
-    {
-        read_incoming_link(&m->top, s=
ock);
-        if (!IS_SIG(&m->top))
-        {
-            multi_process_=
incoming_link(m, NULL, mpp_flags, sock);
-        }
-    }
-}
diff --git a/=
src/openvpn/mudp=2Eh b/src/openvpn/mudp=2Eh
index 6567539=2E=2Ec38d9e5 1006=
44
--- a/src/openvpn/mudp=2Eh
+++ b/src/openvpn/mudp=2Eh
@@ -30,7 +30,6 @@
=
 struct context;
 struct multi_context;
 
-void multi_process_io_udp(struct=
 multi_context *m, struct link_socket *sock, unsigned int rwflags);
 /*****=
*********************************************************************/
 /**=

  * Get, and if necessary create, the multi_instance associated with a
dif=
f --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec
index e7d9c53=2E=2E=
9c65ca7 100644
--- a/src/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -=
2904,7 +2904,7 @@
             if (mi)
             {
                 /* c=
ontinue authentication, perform NCP negotiation and send push_reply */
-   =
             multi_io_action(m, mi, TA_INSTANCE_POST, false);
+            =
    multi_io_action(m, mi, NULL, TA_INSTANCE_POST, false);
             }
 =
            else
             {
@@ -4381,7 +4381,7 @@
         }
         e=
lse if (status =3D=3D 0)
         {
-            multi_io_action(multi, NUL=
L, TA_TIMEOUT, false);
+            multi_io_action(multi, NULL, NULL, TA_T=
IMEOUT, false);
         }
 
         MULTI_CHECK_SIG(multi);
diff --git a/=
src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec
index 39c5fdf=2E=2E211a=
290 100644
--- a/src/openvpn/multi_io=2Ec
+++ b/src/openvpn/multi_io=2Ec
@@=
 -352,27 +352,24 @@
 }
 
 /*
- * Determine which instance has pending outpu=
t
- * and prepare the output for sending in
- * the to_link buffer=2E
+ * D=
etermine which instance has output for the
+ * link: the pending instance, =
or else mi itself=2E
  */
 static struct multi_instance *
-multi_io_write_l=
ink_pre(struct multi_context *m)
+multi_io_write_link_pre(struct multi_cont=
ext *m, struct multi_instance *mi)
 {
-    struct multi_instance *mi =3D NU=
LL;
-
     if (m->pending)
     {
-        mi =3D m->pending;
+        retu=
rn m->pending;
     }
-    else if (mbuf_defined(m->mbuf))
+    if (mi && L=
INK_OUT(&mi->context))
     {
-        mi =3D multi_get_queue(m->mbuf);
+  =
      return mi;
     }
-    return mi;
+    return NULL;
 }
 
-bool
+stati=
c bool
 multi_io_send_link(struct multi_context *m, struct multi_instance *=
mi, const unsigned int mpp_flags)
 {
     bool ret =3D true;
@@ -405,11 +40=
2,12 @@
 }
 
 static bool
-multi_io_write_link(struct multi_context *m, boo=
l defer, const unsigned int mpp_flags)
+multi_io_write_link(struct multi_co=
ntext *m, struct multi_instance *mi, bool defer,
+                    const=
 unsigned int mpp_flags)
 {
-    struct multi_instance *mi =3D multi_io_wri=
te_link_pre(m);
     bool ret =3D true;
 
+    mi =3D multi_io_write_link_p=
re(m, mi);
     if (mi)
     {
         if ((defer && !proto_is_dgram(mi->c=
ontext=2Ec2=2Elink_sockets[0]->info=2Eproto))
@@ -450,7 +448,8 @@
 }
 
 sta=
tic struct multi_instance *
-multi_io_dispatch(struct multi_context *m, str=
uct multi_instance *mi, const int action)
+multi_io_dispatch(struct multi_c=
ontext *m, struct multi_instance *mi, struct link_socket *sock,
+          =
        const int action)
 {
     const unsigned int mpp_flags =3D MPP_PRE_=
SELECT | MPP_RECORD_TOUCH;
     struct multi_instance *touched =3D mi;
@@ -=
472,21 +471,28 @@
 
         case TA_SOCKET_READ:
         case TA_SOCKET_R=
EAD_RESIDUAL:
-            ASSERT(mi);
-            ASSERT(mi->context=2Ec2=
=2Elink_sockets);
-            ASSERT(mi->context=2Ec2=2Elink_sockets[0]);
=
-            set_prefix(mi);
-            read_incoming_link(&mi->context, =
mi->context=2Ec2=2Elink_sockets[0]);
-            clear_prefix();
-        =
    if (!IS_SIG(&mi->context))
+        {
+            struct context *c =
=3D multi_get_context(m, mi);
+
+            if (mi)
             {
-      =
          multi_process_incoming_link(m, mi, mpp_flags, mi->context=2Ec2=2E=
link_sockets[0]);
-                if (!IS_SIG(&mi->context))
+            =
    ASSERT(mi->context=2Ec2=2Elink_sockets);
+                sock =3D mi->=
context=2Ec2=2Elink_sockets[0];
+                set_prefix(mi);
+         =
   }
+            ASSERT(sock);
+            read_incoming_link(c, sock);
+=
            clear_prefix();
+            if (!IS_SIG(c))
+            {
+  =
              multi_process_incoming_link(m, mi, mpp_flags, sock);
+       =
         if (!IS_SIG(c))
                 {
-                    stream_buf=
_read_setup(mi->context=2Ec2=2Elink_sockets[0]);
+                    strea=
m_buf_read_setup(sock);
                 }
             }
             brea=
k;
+        }
 
         case TA_TIMEOUT:
             multi_process_timeou=
t(m, mpp_flags);
@@ -506,11 +512,11 @@
             break;
 
         case =
TA_SOCKET_WRITE:
-            multi_io_write_link(m, false, mpp_flags);
+  =
          multi_io_write_link(m, mi, false, mpp_flags);
             break;=

 
         case TA_SOCKET_WRITE_DEFERRED:
-            multi_io_write_link=
(m, true, mpp_flags);
+            multi_io_write_link(m, mi, true, mpp_fla=
gs);
             break;
 
         case TA_INITIAL:
@@ -618,11 +624,11 @@
=
                     mi =3D ev_arg->u=2Emi;
                     if (e->rwf=
lags & EVENT_WRITE)
                     {
-                        multi_i=
o_action(m, mi, TA_SOCKET_WRITE_READY, false);
+                        mul=
ti_io_action(m, mi, NULL, TA_SOCKET_WRITE_READY, false);
                  =
   }
                     else if (e->rwflags & EVENT_READ)
               =
      {
-                        multi_io_action(m, mi, TA_SOCKET_READ, fal=
se);
+                        multi_io_action(m, mi, NULL, TA_SOCKET_READ, =
false);
                     }
                     break;
 
@@ -637,18 +64=
3,21 @@
                     {
                         socket_reset_listen=
_persistent(ev_arg->u=2Esock);
                         mi =3D multi_create=
_instance_tcp(m, ev_arg->u=2Esock);
+                        /* monitor and=
/or handle events that are
+                         * triggered in success=
ion by the first one
+                         * before returning to the ma=
in loop=2E */
+                        if (mi)
+                        {
+=
                            multi_io_action(m, mi, NULL, TA_INITIAL, false)=
;
+                        }
                     }
-                    el=
se
+                    else if (e->rwflags & EVENT_WRITE)
                =
     {
-                        multi_process_io_udp(m, ev_arg->u=2Esock, e=
->rwflags);
-                        mi =3D m->pending;
+                  =
      multi_io_action(m, NULL, NULL, TA_SOCKET_WRITE, false);
             =
        }
-                    /* monitor and/or handle events that are
-  =
                   * triggered in succession by the first one
-            =
         * before returning to the main loop=2E */
-                    if =
(mi)
+                    else if (e->rwflags & EVENT_READ)
               =
      {
-                        multi_io_action(m, mi, TA_INITIAL, false);=

+                        multi_io_action(m, NULL, ev_arg->u=2Esock, TA_SOC=
KET_READ, false);
                     }
                     break;
      =
       }
@@ -668,11 +677,11 @@
                 {
                     if (=
e->rwflags & EVENT_WRITE)
                     {
-                        m=
ulti_io_action(m, NULL, TA_TUN_WRITE, false);
+                        mult=
i_io_action(m, NULL, NULL, TA_TUN_WRITE, false);
                     }
   =
                  else if (e->rwflags & EVENT_READ)
                     {
=
-                        multi_io_action(m, NULL, TA_TUN_READ, false);
+   =
                     multi_io_action(m, NULL, NULL, TA_TUN_READ, false);
  =
                   }
                 }
 
@@ -703,19 +712,22 @@
     multi_=
io->n_esr =3D 0;
 
     /*
-     * Drain the queued mbuf packets, datagram =
and TCP instances alike
+     * Drain the queued mbuf packets, datagram and=
 TCP instances alike:
+     * multi_get_queue() prepares each one in the to=
_link buffer of its
+     * instance=2E
      */
     {
         struct mul=
ti_instance *mi;
-        while (!IS_SIG(&m->top) && (mi =3D mbuf_peek(m->m=
buf)) !=3D NULL)
+        while (!IS_SIG(&m->top) && (mi =3D multi_get_queu=
e(m->mbuf)) !=3D NULL)
         {
-            multi_io_action(m, mi, TA_SO=
CKET_WRITE, true);
+            multi_io_action(m, mi, NULL, TA_SOCKET_WRIT=
E, true);
         }
     }
 }
 
 void
-multi_io_action(struct multi_contex=
t *m, struct multi_instance *mi, int action, bool poll)
+multi_io_action(st=
ruct multi_context *m, struct multi_instance *mi, struct link_socket *sock,=

+                int action, bool poll)
 {
     bool tun_input_pending =3D=
 false;
 
@@ -748,7 +760,7 @@
         /*
          * Dispatch the action
 =
         */
-        struct multi_instance *touched =3D multi_io_dispatch(m=
, mi, action);
+        struct multi_instance *touched =3D multi_io_dispatc=
h(m, mi, sock, action);
 
         /*
          * Signal received or connec=
tion
diff --git a/src/openvpn/multi_io=2Eh b/src/openvpn/multi_io=2Eh
index=
 4d56e25=2E=2E591225c 100644
--- a/src/openvpn/multi_io=2Eh
+++ b/src/openv=
pn/multi_io=2Eh
@@ -69,11 +69,9 @@
 
 void multi_io_process_io(struct multi=
_context *m);
 
-void multi_io_action(struct multi_context *m, struct multi=
_instance *mi, int action, bool poll);
+void multi_io_action(struct multi_c=
ontext *m, struct multi_instance *mi, struct link_socket *sock,
+          =
           int action, bool poll);
 
 void multi_io_delete_event(struct mul=
ti_io *multi_io, event_t event);
 
-bool multi_io_send_link(struct multi_co=
ntext *m, struct multi_instance *mi,
-                        const unsigne=
d int mpp_flags);
-
 #endif /* ifndef MULTI_IO_H */

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2046?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ger=
rit-Branch: master
Gerrit-Change-Id: Ia7a31ff1c3792104101cb2e828be3b7fd8f44=
156
Gerrit-Change-Number: 2046
Gerrit-PatchSet: 4
Gerrit-Owner: Gianmarco D=
e Gregori <gianmarco@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-o=
penvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbo=
x=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attenti=
on: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>

--lIRQ6xf0p5s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gianmarco De Gregori=2E </p>
<p>Gianmar=
co De Gregori <strong>uploaded patch set #4</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2046?usp=3Demail">V=
iew Change</a></p><p>The change is no longer submittable: checks~ChecksSubm=
itRule is unsatisfied now=2E</p><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">multi_io: dispatch UDP events=
 through TA_SOCKET_READ/TA_SOCKET_WRITE<br><br>UDP socket events were handl=
ed by multi_process_io_udp() outside the<br>multi_io_action() state machine=
 and re-entered it via TA_INITIAL,<br>running multi_process_post() twice=2E=
<br><br>Dispatch them as TA_SOCKET_READ, with mi =3D=3D NULL and the socket=
 passed<br>explicitly, and TA_SOCKET_WRITE, so that pending output is flush=
ed<br>within the same event=2E Drop multi_process_io_udp(); multi_io_send_l=
ink()<br>has no caller left outside multi_io=2Ec and becomes static=2E<br><=
br>TA_SOCKET_WRITE fell back to the bcast/c2c queue when there was no<br>pe=
nding instance, and only the queue drain at the end of<br>multi_io_process_=
io() relied on that=2E A UDP EVENT_WRITE would now reach<br>the fallback to=
o and write a queued packet, possibly for a TCP instance,<br>outside the dr=
ain=2E Let the drain extract the packets itself with<br>multi_get_queue(), =
and make TA_SOCKET_WRITE write only output that is<br>already prepared: the=
 pending instance&#39;s, or else that of mi=2E<br><br>Change-Id: Ia7a31ff1c=
3792104101cb2e828be3b7fd8f44156<br>Signed-off-by: Gianmarco De Gregori &lt;=
gianmarco@mandelbit=2Ecom&gt;<br>---<br>M src/openvpn/mudp=2Ec<br>M src/ope=
nvpn/mudp=2Eh<br>M src/openvpn/multi=2Ec<br>M src/openvpn/multi_io=2Ec<br>M=
 src/openvpn/multi_io=2Eh<br>5 files changed, 59 insertions(+), 87 deletion=
s(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mon=
ospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418=
/openvpn refs/changes/46/2046/4</pre><pre style=3D"font-family: monospace,m=
onospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/mudp=2Ec b=
/src/openvpn/mudp=2Ec</span><br><span>index 0e1e21d=2E=2E7249102 100644</sp=
an><br><span>--- a/src/openvpn/mudp=2Ec</span><br><span>+++ b/src/openvpn/m=
udp=2Ec</span><br><span>@@ -29,7 +29,6 @@</span><br><span> #include &quot;m=
ulti=2Eh&quot;</span><br><span> #include &lt;inttypes=2Eh&gt;</span><br><sp=
an> #include &quot;forward=2Eh&quot;</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-#include &quot;multi_io=2Eh&quot;</span><br><span> </span><b=
r><span> #include &quot;memdbg=2Eh&quot;</span><br><span> #include &quot;ss=
l_pkt=2Eh&quot;</span><br><span>@@ -462,39 +461,3 @@</span><br><span>     A=
SSERT(!(mi &amp;&amp; mi-&gt;halt));</span><br><span>     return mi;</span>=
<br><span> }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-/*</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">- * Send a packet to UDP socket=2E</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">- */</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-static inline void</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-multi_process_outgoing_link(struct multi_context *m, const=
 unsigned int mpp_flags)</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (m-&gt;pen=
ding)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        multi_io_send_link(m, m-=
&gt;pending, mpp_flags);</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-/*</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>- * Process a UDP socket event=2E</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">- */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-void<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-multi_process_io_udp(s=
truct multi_context *m, struct link_socket *sock, unsigned int rwflags)</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    const unsigned int mpp_flags =3D (MPP_P=
RE_SELECT | MPP_CLOSE_ON_SIGNAL);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    /* UD=
P port ready to accept write */</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-    if (rwflags &amp; SOCKET_WRITE)</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        multi_process_outgoing_link(m, mpp_flags);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-    /* Incoming data on UDP port */</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    else if (rwflags &amp; SOCKET_READ)<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        read_incoming_link(&amp;m-&gt;=
top, sock);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if=
 (!IS_SIG(&amp;m-&gt;top))</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-        {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     multi_process_incoming_link(m, NULL, mpp_flags, sock);</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-}</span><br><span>diff --git a/src/openvpn/mudp=2Eh b/src/openvpn=
/mudp=2Eh</span><br><span>index 6567539=2E=2Ec38d9e5 100644</span><br><span=
>--- a/src/openvpn/mudp=2Eh</span><br><span>+++ b/src/openvpn/mudp=2Eh</spa=
n><br><span>@@ -30,7 +30,6 @@</span><br><span> struct context;</span><br><s=
pan> struct multi_context;</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-void multi_process_io_udp(struct multi_context *m, s=
truct link_socket *sock, unsigned int rwflags);</span><br><span> /*********=
*****************************************************************/</span><b=
r><span> /**</span><br><span>  * Get, and if necessary create, the multi_in=
stance associated with a</span><br><span>diff --git a/src/openvpn/multi=2Ec=
 b/src/openvpn/multi=2Ec</span><br><span>index e7d9c53=2E=2E9c65ca7 100644<=
/span><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openv=
pn/multi=2Ec</span><br><span>@@ -2904,7 +2904,7 @@</span><br><span>        =
     if (mi)</span><br><span>             {</span><br><span>               =
  /* continue authentication, perform NCP negotiation and send push_reply *=
/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                mult=
i_io_action(m, mi, TA_INSTANCE_POST, false);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                multi_io_action(m, mi, NULL, TA_IN=
STANCE_POST, false);</span><br><span>             }</span><br><span>       =
      else</span><br><span>             {</span><br><span>@@ -4381,7 +4381,=
7 @@</span><br><span>         }</span><br><span>         else if (status =
=3D=3D 0)</span><br><span>         {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-            multi_io_action(multi, NULL, TA_TIMEOUT, false);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            multi_i=
o_action(multi, NULL, NULL, TA_TIMEOUT, false);</span><br><span>         }<=
/span><br><span> </span><br><span>         MULTI_CHECK_SIG(multi);</span><b=
r><span>diff --git a/src/openvpn/multi_io=2Ec b/src/openvpn/multi_io=2Ec</s=
pan><br><span>index 39c5fdf=2E=2E211a290 100644</span><br><span>--- a/src/o=
penvpn/multi_io=2Ec</span><br><span>+++ b/src/openvpn/multi_io=2Ec</span><b=
r><span>@@ -352,27 +352,24 @@</span><br><span> }</span><br><span> </span><b=
r><span> /*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Determi=
ne which instance has pending output</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">- * and prepare the output for sending in</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">- * the to_link buffer=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * Determine which instance has outp=
ut for the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * link: =
the pending instance, or else mi itself=2E</span><br><span>  */</span><br><=
span> static struct multi_instance *</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-multi_io_write_link_pre(struct multi_context *m)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+multi_io_write_link_pre(struct =
multi_context *m, struct multi_instance *mi)</span><br><span> {</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    struct multi_instance *mi =3D=
 NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><spa=
n>     if (m-&gt;pending)</span><br><span>     {</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        mi =3D m-&gt;pending;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        return m-&gt;pending;</span><b=
r><span>     }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    els=
e if (mbuf_defined(m-&gt;mbuf))</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (mi &amp;&amp; LINK_OUT(&amp;mi-&gt;context))</span><br>=
<span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        m=
i =3D multi_get_queue(m-&gt;mbuf);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return mi;</span><br><span>     }</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-    return mi;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    return NULL;</span><br><span> }</span><br=
><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span>=
 multi_io_send_link(struct multi_context *m, struct multi_instance *mi, con=
st unsigned int mpp_flags)</span><br><span> {</span><br><span>     bool ret=
 =3D true;</span><br><span>@@ -405,11 +402,12 @@</span><br><span> }</span><=
br><span> </span><br><span> static bool</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-multi_io_write_link(struct multi_context *m, bool defer, =
const unsigned int mpp_flags)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+multi_io_write_link(struct multi_context *m, struct multi_instanc=
e *mi, bool defer,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                   const unsigned int mpp_flags)</span><br><span> {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-    struct multi_instance *mi=
 =3D multi_io_write_link_pre(m);</span><br><span>     bool ret =3D true;</s=
pan><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
mi =3D multi_io_write_link_pre(m, mi);</span><br><span>     if (mi)</span><=
br><span>     {</span><br><span>         if ((defer &amp;&amp; !proto_is_dg=
ram(mi-&gt;context=2Ec2=2Elink_sockets[0]-&gt;info=2Eproto))</span><br><spa=
n>@@ -450,7 +448,8 @@</span><br><span> }</span><br><span> </span><br><span>=
 static struct multi_instance *</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-multi_io_dispatch(struct multi_context *m, struct multi_instance =
*mi, const int action)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+multi_io_dispatch(struct multi_context *m, struct multi_instance *mi, st=
ruct link_socket *sock,</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                  const int action)</span><br><span> {</span><br><span>=
     const unsigned int mpp_flags =3D MPP_PRE_SELECT | MPP_RECORD_TOUCH;</s=
pan><br><span>     struct multi_instance *touched =3D mi;</span><br><span>@=
@ -472,21 +471,28 @@</span><br><span> </span><br><span>         case TA_SOC=
KET_READ:</span><br><span>         case TA_SOCKET_READ_RESIDUAL:</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-            ASSERT(mi);</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-            ASSERT(mi-&gt;cont=
ext=2Ec2=2Elink_sockets);</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            ASSERT(mi-&gt;context=2Ec2=2Elink_sockets[0]);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            set_prefix(mi);</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-            read_incoming_li=
nk(&amp;mi-&gt;context, mi-&gt;context=2Ec2=2Elink_sockets[0]);</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-            clear_prefix();</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (!IS_SIG(&am=
p;mi-&gt;context))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 struct context *c =3D multi_get_context(m, mi);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            if (mi)</span><br><span>             {</span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-                multi_process_incomi=
ng_link(m, mi, mpp_flags, mi-&gt;context=2Ec2=2Elink_sockets[0]);</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                if (!IS_SIG(&am=
p;mi-&gt;context))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
               ASSERT(mi-&gt;context=2Ec2=2Elink_sockets);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                sock =3D mi-&gt;cont=
ext=2Ec2=2Elink_sockets[0];</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                set_prefix(mi);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+            ASSERT(sock);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            read_incoming_link(c, sock);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            clear_prefix();</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            if (!IS_SIG(c)=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                multi_pr=
ocess_incoming_link(m, mi, mpp_flags, sock);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                if (!IS_SIG(c))</span><br><span>  =
               {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
               stream_buf_read_setup(mi-&gt;context=2Ec2=2Elink_sockets[0])=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                  =
  stream_buf_read_setup(sock);</span><br><span>                 }</span><br=
><span>             }</span><br><span>             break;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span> </span><br=
><span>         case TA_TIMEOUT:</span><br><span>             multi_process=
_timeout(m, mpp_flags);</span><br><span>@@ -506,11 +512,11 @@</span><br><sp=
an>             break;</span><br><span> </span><br><span>         case TA_S=
OCKET_WRITE:</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   multi_io_write_link(m, false, mpp_flags);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            multi_io_write_link(m, mi, false, mpp_=
flags);</span><br><span>             break;</span><br><span> </span><br><sp=
an>         case TA_SOCKET_WRITE_DEFERRED:</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            multi_io_write_link(m, true, mpp_flags);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            multi_io_=
write_link(m, mi, true, mpp_flags);</span><br><span>             break;</sp=
an><br><span> </span><br><span>         case TA_INITIAL:</span><br><span>@@=
 -618,11 +624,11 @@</span><br><span>                     mi =3D ev_arg-&gt;=
u=2Emi;</span><br><span>                     if (e-&gt;rwflags &amp; EVENT_=
WRITE)</span><br><span>                     {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                        multi_io_action(m, mi, TA_S=
OCKET_WRITE_READY, false);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                        multi_io_action(m, mi, NULL, TA_SOCKET_WRITE=
_READY, false);</span><br><span>                     }</span><br><span>    =
                 else if (e-&gt;rwflags &amp; EVENT_READ)</span><br><span> =
                    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                        multi_io_action(m, mi, TA_SOCKET_READ, false);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
multi_io_action(m, mi, NULL, TA_SOCKET_READ, false);</span><br><span>      =
               }</span><br><span>                     break;</span><br><spa=
n> </span><br><span>@@ -637,18 +643,21 @@</span><br><span>                 =
    {</span><br><span>                         socket_reset_listen_persiste=
nt(ev_arg-&gt;u=2Esock);</span><br><span>                         mi =3D mu=
lti_create_instance_tcp(m, ev_arg-&gt;u=2Esock);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                        /* monitor and/or hand=
le events that are</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                        * triggered in succession by the first one</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                         * b=
efore returning to the main loop=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                        if (mi)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                        {</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                            multi_io_a=
ction(m, mi, NULL, TA_INITIAL, false);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+                        }</span><br><span>              =
       }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
       else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
            else if (e-&gt;rwflags &amp; EVENT_WRITE)</span><br><span>     =
                {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
                    multi_process_io_udp(m, ev_arg-&gt;u=2Esock, e-&gt;rwfl=
ags);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
        mi =3D m-&gt;pending;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                        multi_io_action(m, NULL, NULL, TA_SOCKET_=
WRITE, false);</span><br><span>                     }</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    /* monitor and/or handl=
e events that are</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
                 * triggered in succession by the first one</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-                     * before returni=
ng to the main loop=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                    if (mi)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                    else if (e-&gt;rwflags &amp; EVENT_READ)</s=
pan><br><span>                     {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                        multi_io_action(m, mi, TA_INITIAL, f=
alse);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+             =
           multi_io_action(m, NULL, ev_arg-&gt;u=2Esock, TA_SOCKET_READ, fa=
lse);</span><br><span>                     }</span><br><span>              =
       break;</span><br><span>             }</span><br><span>@@ -668,11 +67=
7,11 @@</span><br><span>                 {</span><br><span>                =
     if (e-&gt;rwflags &amp; EVENT_WRITE)</span><br><span>                 =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
        multi_io_action(m, NULL, TA_TUN_WRITE, false);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                        multi_io_action(=
m, NULL, NULL, TA_TUN_WRITE, false);</span><br><span>                     }=
</span><br><span>                     else if (e-&gt;rwflags &amp; EVENT_RE=
AD)</span><br><span>                     {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                        multi_io_action(m, NULL, TA_TU=
N_READ, false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                    multi_io_action(m, NULL, NULL, TA_TUN_READ, false);</sp=
an><br><span>                     }</span><br><span>                 }</spa=
n><br><span> </span><br><span>@@ -703,19 +712,22 @@</span><br><span>     mu=
lti_io-&gt;n_esr =3D 0;</span><br><span> </span><br><span>     /*</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-     * Drain the queued mbuf pa=
ckets, datagram and TCP instances alike</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+     * Drain the queued mbuf packets, datagram and TCP =
instances alike:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
  * multi_get_queue() prepares each one in the to_link buffer of its</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+     * instance=2E</span><=
br><span>      */</span><br><span>     {</span><br><span>         struct mu=
lti_instance *mi;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
    while (!IS_SIG(&amp;m-&gt;top) &amp;&amp; (mi =3D mbuf_peek(m-&gt;mbuf)=
) !=3D NULL)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 while (!IS_SIG(&amp;m-&gt;top) &amp;&amp; (mi =3D multi_get_queue(m-&gt;mb=
uf)) !=3D NULL)</span><br><span>         {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            multi_io_action(m, mi, TA_SOCKET_WRITE, tr=
ue);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            mul=
ti_io_action(m, mi, NULL, TA_SOCKET_WRITE, true);</span><br><span>         =
}</span><br><span>     }</span><br><span> }</span><br><span> </span><br><sp=
an> void</span><br><span style=3D"color: hsl(0, 100%, 40%);">-multi_io_acti=
on(struct multi_context *m, struct multi_instance *mi, int action, bool pol=
l)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+multi_io_action(s=
truct multi_context *m, struct multi_instance *mi, struct link_socket *sock=
,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                in=
t action, bool poll)</span><br><span> {</span><br><span>     bool tun_input=
_pending =3D false;</span><br><span> </span><br><span>@@ -748,7 +760,7 @@</=
span><br><span>         /*</span><br><span>          * Dispatch the action<=
/span><br><span>          */</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-        struct multi_instance *touched =3D multi_io_dispatch(m, mi, =
action);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        str=
uct multi_instance *touched =3D multi_io_dispatch(m, mi, sock, action);</sp=
an><br><span> </span><br><span>         /*</span><br><span>          * Sign=
al received or connection</span><br><span>diff --git a/src/openvpn/multi_io=
=2Eh b/src/openvpn/multi_io=2Eh</span><br><span>index 4d56e25=2E=2E591225c =
100644</span><br><span>--- a/src/openvpn/multi_io=2Eh</span><br><span>+++ b=
/src/openvpn/multi_io=2Eh</span><br><span>@@ -69,11 +69,9 @@</span><br><spa=
n> </span><br><span> void multi_io_process_io(struct multi_context *m);</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-void mu=
lti_io_action(struct multi_context *m, struct multi_instance *mi, int actio=
n, bool poll);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void =
multi_io_action(struct multi_context *m, struct multi_instance *mi, struct =
link_socket *sock,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                    int action, bool poll);</span><br><span> </span><br><sp=
an> void multi_io_delete_event(struct multi_io *multi_io, event_t event);</=
span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-bool =
multi_io_send_link(struct multi_context *m, struct multi_instance *mi,</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-                        co=
nst unsigned int mpp_flags);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-</span><br><span> #endif /* ifndef MULTI_IO_H */</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2046?u=
sp=3Demail">change 2046</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2046?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchse=
t </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div s=
tyle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:n=
one"> Gerrit-Change-Id: Ia7a31ff1c3792104101cb2e828be3b7fd8f44156 </div>
<d=
iv style=3D"display:none"> Gerrit-Change-Number: 2046 </div>
<div style=3D"=
display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerri=
t-Owner: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Gianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>

</b=
ody></html>
--lIRQ6xf0p5s=--


--===============7156134271153997567==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7156134271153997567==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7156134271153997567==--

