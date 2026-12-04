Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DEC606A338
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hFZr8r9/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=PFzK3Q2m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mvYXvU1h;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QIy7zp43
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lx7z2G59oQ3uvToegkOuJjVN9WL9B/E59eKZ3b7M3no=; b=hFZr8r9/Bppu039wsFaHZaecB6
	VhO0nCvCahocSCElj46uzX0iP1G313EbfoR12SEDylYSPGK/YOjXZ39YJ3AMqCnrhjii6i3FXbp/O
	7Uw9Wu+LMTejAqqwqNoNADp3iQETyjlFYophk1Mz/u3xQsOtrYM50TNt7KJk7hbfB7io=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZJfx-0000000076b-3Ml1;
	Fri, 04 Dec 2026 03:09:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZJfw-0000000076F-2r8d
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YosAxzwDtG7EuwFRnyDbrr0tyGBNolV/gGCXMwNolTk=; b=PFzK3Q2mg/S5cBhFixZ8h0TNu1
 dgv7O0U081ClNgU3inswgQSXlTnzX7nfrKnlGQXCbEhGRHaA5eVXgvOumiMkONW2IEhwoJnZr+olw
 C+zAq5fuwyPo6ZcvREQkiUJXt48oOXTRnnN4UruTgWpz5u8LuInkjlDlYtI42S1eCxDk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YosAxzwDtG7EuwFRnyDbrr0tyGBNolV/gGCXMwNolTk=; b=mvYXvU1hv6lSc9hW3L2apuLGMT
 o1r6JdaBYfBfQgcPr9ladz9hVvbaiqrdbRgxqr4PYPse9biHlaDg+vq/TlnG8/r1jEsimm2UlHUWn
 92PBOTcnDshEHia0FhBidmD3HbuYuH3RhIDN0Hm4RU3wmg75/zvt6FIHO1RC3r5461NA=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZJfu-000000001CQ-2FYx for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 03:09:32 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so349978f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 19:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796353764; x=1796958564; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YosAxzwDtG7EuwFRnyDbrr0tyGBNolV/gGCXMwNolTk=;
 b=QIy7zp43n3Pfk2I6dQDetjFaLFQgiAu0G8rcOMFHl3Cirh8qCTa+ntXMYtlEbKFXd2
 fRN0HkPRLQlBelsNPhEwKEpn4r8SPMyCnWf+ww4N4sOqCOCB+f6Un6bPOebvryinyXVe
 3gGVCM2/J0n/PjM/y3rX4tXcP3NrzvDjDVglpB8njbGSecqyGerhchDyZxeeJL2N535Y
 mixh6Nipft9T5xTlRUQKwEMtSHLPLKCNCAjDRhENPRjg7d9k7d3LrDr6H6gwMsoj/Czw
 m/R8t1e6OFj67zSAUhfRC/85Yo4GH0r8LvvEe8xDcavmWvOMNQvDd31kN8OQXsj2RVTe
 J7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796353764; x=1796958564;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YosAxzwDtG7EuwFRnyDbrr0tyGBNolV/gGCXMwNolTk=;
 b=D8MTUPyJIuepLdHtL4RrzabVclmzD0nA4mTVy4FaekSZZYkMLBJWe8+pYZaxKFXlCo
 Z6eVX5TUM+4oU0+iNhvUqNREVKFLvuZU4FWOpmylTzNMj8NsvUha23ElscZN1R4VovaV
 mkWyauNExkLgNd6DyJjy7KbqHtVRMmJcCn3qSaRk1i+O4JyraCctqqx92znErjwudBOa
 oi1UV090X5umFzWNfD6XTcx2QUorDAjKSlcn6xBsiR9Wi7/LBIN81ZFL6Ny0D83gllhv
 Oq8zDscI+HTATRPo/z5aof69ouTWoYNiFLuKPN1vOZlUbioTbbBzfYVpOdKGoDCJohLj
 VEag==
X-Gm-Message-State: APuU4Z8SzBX6Uz1nlP4mRzvIePBGQ3ANPPVyxgAYGQyPszM8WWdCOIPo
 jm/DON+brvHT/AUDIwdnqOpRr0BqMoZT2/UT5KpzFjzEYtBXYpGKaw9y41nhaetSponl6bv4syx
 wWjQcQFQKQ7uz3c9xJdeEU/xfYc34x0qmt3r72tJn04UyJw+bkXZhlE64vseizN1VCg5a4GAZ0q
 9VnNGnRQ==
X-Gm-Gg: AZFdTZfKu2p4JmBif2UtbFgzCn0SeMkKiiQ+DAR0vq9TtYgoZt9ZDT/mr+BGxIF6+Yd
 jfpz9/NDGyM8kzcUDYt7C4DkOng4m0kSlbv13BJVYWy6RJV0SGnjuQS/0vo7TLpPGEgOH10mDMm
 4jeP+Cap27R6RDRHcISQUiCwUjP0LHtsxJshbA8sl7z2/NNj3+0uR/SrLM7t9JV2XJhfyPXZ4jr
 fHWi4xpcMNRrqiti+sOdf/kU/IHpbN1V/Ot9nGqEQbdyApWzscyTBDoKxodnJ5M6aCAJAE9BLuh
 a3oP7FcpfWA1PIvq9v03scZFzn4tUqvwEF2X2UylFtiYc6lRXFZ2OWECpSwSaJ7/upHQn44fkUP
 K46qHOoQBygtx7nYDDVyAKwaNYMsjuSC4v9UKeCzz1to4fKD/ebuhrGJKu+Ut1d3i1hvdjZSYbk
 qaQiljXEW5kQUQjtyzYuUzi1HtR6Qtv2C1YjoCh7peUNfsa5N8FosWZwZGpv4iP61k/scoJmO6q
 d2siY5LMTK9gMHFjhwWsQqvf02TFD6K5PLstceQqNc4WoTs0PZwDS8L069mMtKNBlUyz6pqAAi+
 J1KDk2BVe53RUl4J81TGjoOB2HPvxb06jg+iCRRmpwASefkboX92H1EdlN1hpMCfbs4BS39oAnT
 0xncRT5tnqcz/8u+5ae4UI5fFJw1CzM9BYBtLs3uwQ2ohRVWurHSgVIvw31uT82p2xaXo+tbSDT
 vYN25RT386GPzxeg==
X-Received: by 2002:a05:6000:4205:b0:491:45bc:d69a with SMTP id
 ffacd0b85a97d-4d1ebd96371mr1418092f8f.44.1796353763794; 
 Thu, 03 Dec 2026 19:09:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8b54sm2384308f8f.17.2026.12.03.19.09.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 19:09:23 -0800 (PST)
X-Google-Original-From: "Gianmarco De Gregori (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 03:09:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I49777902951d3a05c48cddd0d33c14e028e5d706
X-Gerrit-Change-Number: 2047
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2047?usp=email>
X-Gerrit-Commit: 0cc81963fddfb1ece851c8de65e1957baf3e737c
In-Reply-To: <gerrit.1793094393000.I49777902951d3a05c48cddd0d33c14e028e5d706@gerrit.openvpn.net>
References: <gerrit.1793094393000.I49777902951d3a05c48cddd0d33c14e028e5d706@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDk0MzkzMDAwLkk0OTc3NzkwMjk1MWQzYTA1YzQ4Y2RkZDBkMzNjMTRlMDI4ZTVkNzA2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <af06a06adb967e1e952aa885a102477cc32186b8-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZJfu-000000001CQ-2FYx
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi: resume
 deferred auth through multi_io_action()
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
Content-Type: multipart/mixed; boundary="===============4788460382456420927=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4788460382456420927==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XMAq1hydbxg="; charset=UTF-8

--XMAq1hydbxg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gianmarco De Gregori=2E=


Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like you to reexamine a c=
hange=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2047?=
usp=3Demail

to look at the new patch set (#4)=2E

The change is no longer =
submittable: checks~ChecksSubmitRule is unsatisfied now=2E


Change subject=
: multi: resume deferred auth through multi_io_action()
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi: resume deferred auth thr=
ough multi_io_action()

multi_process_file_closed() is the last place where=
 multi_process_post()
runs without a multi_io_action() following it, so any=
 output it produces
stays in m->pending across event_wait()=2E

Add TA_INST=
ANCE_POST, which only runs multi_process_post() on the given
instance, and =
use it so pending output is flushed as for every other
event=2E Likewise, a=
n instance signalled during this post-processing is
now closed right away i=
nstead of on its next event=2E This is needed
before m->pending can be remo=
ved=2E

Change-Id: I49777902951d3a05c48cddd0d33c14e028e5d706
Signed-off-by:=
 Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>
---
M src/openvpn/multi=
=2Ec
M src/openvpn/multi=2Eh
M src/openvpn/multi_io=2Ec
M src/openvpn/multi=
_io=2Eh
4 files changed, 13 insertions(+), 5 deletions(-)


  git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/2047/4

diff --git a=
/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec
index 8dbde76=2E=2Ee7d9c53 1=
00644
--- a/src/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@@ -2876,7 +2=
876,7 @@
  * (or be deferred again by client-connect)
  */
 void
-multi_pro=
cess_file_closed(struct multi_context *m, const unsigned int mpp_flags)
+mu=
lti_process_file_closed(struct multi_context *m)
 {
     char buffer[INOTIF=
Y_EVENT_BUFFER_SIZE];
     ssize_t buffer_i =3D 0;
@@ -2904,7 +2904,7 @@
  =
           if (mi)
             {
                 /* continue authenticati=
on, perform NCP negotiation and send push_reply */
-                multi_p=
rocess_post(m, mi, mpp_flags);
+                multi_io_action(m, mi, TA_I=
NSTANCE_POST, false);
             }
             else
             {
diff =
--git a/src/openvpn/multi=2Eh b/src/openvpn/multi=2Eh
index 3d2e932=2E=2E4a=
93971 100644
--- a/src/openvpn/multi=2Eh
+++ b/src/openvpn/multi=2Eh
@@ -38=
2,9 +382,8 @@
  * Continues authentication and sends push_repl
  *
  * @par=
am m multi_context
- * @param mpp_flags
  */
-void multi_process_file_close=
d(struct multi_context *m, const unsigned int mpp_flags);
+void multi_proce=
ss_file_closed(struct multi_context *m);
 
 #endif
 
diff --git a/src/openv=
pn/multi_io=2Ec b/src/openvpn/multi_io=2Ec
index c06fbda=2E=2E39c5fdf 10064=
4
--- a/src/openvpn/multi_io=2Ec
+++ b/src/openvpn/multi_io=2Ec
@@ -85,6 +8=
5,9 @@
         case TA_TUN_WRITE_TIMEOUT:
             return "TA_TUN_WRIT=
E_TIMEOUT";
 
+        case TA_INSTANCE_POST:
+            return "TA_INSTA=
NCE_POST";
+
         default:
             return "?";
     }
@@ -516,6 +5=
19,11 @@
             multi_process_post(m, mi, mpp_flags);
             br=
eak;
 
+        case TA_INSTANCE_POST:
+            ASSERT(mi);
+          =
  multi_process_post(m, mi, mpp_flags);
+            break;
+
         defa=
ult:
             msg(M_FATAL, "MULTI IO: multi_io_dispatch, unhandled acti=
on=3D%d", action);
     }
@@ -683,7 +691,7 @@
 #ifdef ENABLE_ASYNC_PUSH
   =
              else if (e->arg =3D=3D MULTI_IO_FILE_CLOSE_WRITE)
           =
      {
-                    multi_process_file_closed(m, MPP_PRE_SELECT | =
MPP_RECORD_TOUCH);
+                    multi_process_file_closed(m);
     =
            }
 #endif
         }
diff --git a/src/openvpn/multi_io=2Eh b/sr=
c/openvpn/multi_io=2Eh
index c7f8f89=2E=2E4d56e25 100644
--- a/src/openvpn/=
multi_io=2Eh
+++ b/src/openvpn/multi_io=2Eh
@@ -44,6 +44,7 @@
 #define TA_I=
NITIAL               8
 #define TA_TIMEOUT               9
 #define TA_TUN_=
WRITE_TIMEOUT     10
+#define TA_INSTANCE_POST         11
 
 /*
  * I/O sta=
te and events tracker

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2047?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I49777902951d3a05c48cddd0d33c14e028e5d706
Gerrit-Change-Number: 2047=

Gerrit-PatchSet: 4
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gianmarco De Gregori <gian=
marco@mandelbit=2Ecom>

--XMAq1hydbxg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gianmarco De Gregori=2E </p>
<p>Gianmar=
co De Gregori <strong>uploaded patch set #4</strong> to this change=2E</p><=
p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2047?usp=3Demail">V=
iew Change</a></p><p>The change is no longer submittable: checks~ChecksSubm=
itRule is unsatisfied now=2E</p><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">multi: resume deferred auth t=
hrough multi_io_action()<br><br>multi_process_file_closed() is the last pla=
ce where multi_process_post()<br>runs without a multi_io_action() following=
 it, so any output it produces<br>stays in m-&gt;pending across event_wait(=
)=2E<br><br>Add TA_INSTANCE_POST, which only runs multi_process_post() on t=
he given<br>instance, and use it so pending output is flushed as for every =
other<br>event=2E Likewise, an instance signalled during this post-processi=
ng is<br>now closed right away instead of on its next event=2E This is need=
ed<br>before m-&gt;pending can be removed=2E<br><br>Change-Id: I49777902951=
d3a05c48cddd0d33c14e028e5d706<br>Signed-off-by: Gianmarco De Gregori &lt;gi=
anmarco@mandelbit=2Ecom&gt;<br>---<br>M src/openvpn/multi=2Ec<br>M src/open=
vpn/multi=2Eh<br>M src/openvpn/multi_io=2Ec<br>M src/openvpn/multi_io=2Eh<b=
r>4 files changed, 13 insertions(+), 5 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/47/204=
7/4</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec</spa=
n><br><span>index 8dbde76=2E=2Ee7d9c53 100644</span><br><span>--- a/src/ope=
nvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=2Ec</span><br><span>=
@@ -2876,7 +2876,7 @@</span><br><span>  * (or be deferred again by client-c=
onnect)</span><br><span>  */</span><br><span> void</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-multi_process_file_closed(struct multi_context=
 *m, const unsigned int mpp_flags)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+multi_process_file_closed(struct multi_context *m)</span><br=
><span> {</span><br><span>     char buffer[INOTIFY_EVENT_BUFFER_SIZE];</spa=
n><br><span>     ssize_t buffer_i =3D 0;</span><br><span>@@ -2904,7 +2904,7=
 @@</span><br><span>             if (mi)</span><br><span>             {</sp=
an><br><span>                 /* continue authentication, perform NCP negot=
iation and send push_reply */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                multi_process_post(m, mi, mpp_flags);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                multi_io_action(m=
, mi, TA_INSTANCE_POST, false);</span><br><span>             }</span><br><s=
pan>             else</span><br><span>             {</span><br><span>diff -=
-git a/src/openvpn/multi=2Eh b/src/openvpn/multi=2Eh</span><br><span>index =
3d2e932=2E=2E4a93971 100644</span><br><span>--- a/src/openvpn/multi=2Eh</sp=
an><br><span>+++ b/src/openvpn/multi=2Eh</span><br><span>@@ -382,9 +382,8 @=
@</span><br><span>  * Continues authentication and sends push_repl</span><b=
r><span>  *</span><br><span>  * @param m multi_context</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">- * @param mpp_flags</span><br><span>  */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-void multi_process_file=
_closed(struct multi_context *m, const unsigned int mpp_flags);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+void multi_process_file_closed(=
struct multi_context *m);</span><br><span> </span><br><span> #endif</span><=
br><span> </span><br><span>diff --git a/src/openvpn/multi_io=2Ec b/src/open=
vpn/multi_io=2Ec</span><br><span>index c06fbda=2E=2E39c5fdf 100644</span><b=
r><span>--- a/src/openvpn/multi_io=2Ec</span><br><span>+++ b/src/openvpn/mu=
lti_io=2Ec</span><br><span>@@ -85,6 +85,9 @@</span><br><span>         case =
TA_TUN_WRITE_TIMEOUT:</span><br><span>             return &quot;TA_TUN_WRIT=
E_TIMEOUT&quot;;</span><br><span> </span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        case TA_INSTANCE_POST:</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            return &quot;TA_INSTANCE_POST&quot;;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>   =
      default:</span><br><span>             return &quot;?&quot;;</span><br=
><span>     }</span><br><span>@@ -516,6 +519,11 @@</span><br><span>        =
     multi_process_post(m, mi, mpp_flags);</span><br><span>             bre=
ak;</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        case TA_INSTANCE_POST:</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+            ASSERT(mi);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+            multi_process_post(m, mi, mpp_flags);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            break;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         def=
ault:</span><br><span>             msg(M_FATAL, &quot;MULTI IO: multi_io_di=
spatch, unhandled action=3D%d&quot;, action);</span><br><span>     }</span>=
<br><span>@@ -683,7 +691,7 @@</span><br><span> #ifdef ENABLE_ASYNC_PUSH</sp=
an><br><span>                 else if (e-&gt;arg =3D=3D MULTI_IO_FILE_CLOSE=
_WRITE)</span><br><span>                 {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                    multi_process_file_closed(m, MPP_P=
RE_SELECT | MPP_RECORD_TOUCH);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                    multi_process_file_closed(m);</span><br><spa=
n>                 }</span><br><span> #endif</span><br><span>         }</sp=
an><br><span>diff --git a/src/openvpn/multi_io=2Eh b/src/openvpn/multi_io=
=2Eh</span><br><span>index c7f8f89=2E=2E4d56e25 100644</span><br><span>--- =
a/src/openvpn/multi_io=2Eh</span><br><span>+++ b/src/openvpn/multi_io=2Eh</=
span><br><span>@@ -44,6 +44,7 @@</span><br><span> #define TA_INITIAL       =
        8</span><br><span> #define TA_TIMEOUT               9</span><br><sp=
an> #define TA_TUN_WRITE_TIMEOUT     10</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#define TA_INSTANCE_POST         11</span><br><span> </=
span><br><span> /*</span><br><span>  * I/O state and events tracker</span><=
br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2047?usp=3Demail">change 2047</a>=2E To unsubscribe, or for help writ=
ing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?=
usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2E=
org/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sch=
ema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2047?usp=3Demail"/><meta itemprop=3D"name" content=3D"=
View Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType=
: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I49777902951d3a05c48cddd0d33c14e028e5d=
706 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2047 </div>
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
--XMAq1hydbxg=--


--===============4788460382456420927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4788460382456420927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4788460382456420927==--

