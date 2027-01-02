Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A086606A31F
	for <openvpn-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=nRdoDMm/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Kimb6MJB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ThrnzO1Z;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=O61/kKXB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=DaCH5hX9BiW/nM96zRTMz5JXY07f1qrd0v6bCIZ1Ji4=; b=nRdoDMm/kAFO0RkrUJhB/GeC0K
	Q2QKQ8kVE6KkStsS+RIXgtjydFIKo73zzTStrsgC5/EU4O2lyjKIyIPjDtr3RowDvyOrejKp7iqnm
	OvyswdlAIx/tZB6rX6BcvxJrSSrQHhUKbsIs9AXs+mEkBsS3odp7KkkvfoDfVhQIR/Io=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjmmT-000000000yL-3rlU;
	Sat, 02 Jan 2027 00:15:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjmmF-000000000y2-0b4P
 for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 00:15:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HCYH2LrcKpB2uvtlFTG2E+mlafdpBx7XSQbSwTOnLeU=; b=Kimb6MJBAe20s1YwQPLZUtPbBO
 66RgikrTT2Of4EB3idtcLMo2Pez6xS9zNaRX6Lm1anGaw7jY4yxh/9rr9UBSgYjn9fcEDX7CjRB+J
 V36xWtJo7PFdB0In7xZMXF+rwTFc17mhZpxxJIZzvKxN0lF0cMLGvZYG6Quq4oA7W+9I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HCYH2LrcKpB2uvtlFTG2E+mlafdpBx7XSQbSwTOnLeU=; b=ThrnzO1Zd4HkfJFpaJBci0vipM
 EGRsd144WZ9farZc96QwBG3/Dy7xPHLySvG2WJEV+ESaj2ZJhwQ7z82klLHhdiaDgx2QCEjzrrlx8
 TK9QCm1fEh9Q0aA6yiSic0H6TDpbmmqW36FyvVpOYohLUtWNd4vLGvKVCrCV/1QezP2I=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjmm5-0000000068Q-1YdU for openvpn-devel@lists.sourceforge.net;
 Sat, 02 Jan 2027 00:15:11 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so62697055e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 16:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798848903; x=1799453703; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HCYH2LrcKpB2uvtlFTG2E+mlafdpBx7XSQbSwTOnLeU=;
 b=O61/kKXB5yGYzJKDOcxasf2gyvLSIxQBOVrPsZA7tOj0G6zf0xuYHnxtJ3c9b1DQvB
 s1jF5YEcI9eeDObPBPeOsD2b+Joo+WMCn2kBNxEoN04unpF7TWjAI/DkppKxaCHB8T8h
 bzsr1edWaIEWNfWFR02H6dTJekqP4g8rcXg8AVO7hTGwZ7YssjDGCw57N+dMLmVi1PtU
 hMOX6A1fCWoteXxDmSuNX3I2yQX4gcAKJd9N0JNaOUpYO/4/yt4Q/YWwsVNfoUbGKKb1
 oLokbchn1HMabCJX+0QterNMo61BXqJMmmLRxTtOl/DS85kALlW+PTG1iOrPLW4dgwbn
 +U+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798848903; x=1799453703;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HCYH2LrcKpB2uvtlFTG2E+mlafdpBx7XSQbSwTOnLeU=;
 b=K45PPuvWBDBqcKNJ8wvqpy4s7BEqg1zKeJvmXwSwnd29uuoAFAgsZ0BvmQjAAEE4sB
 QulVaOLkQAFxnOIPQKhtrqIpdB3UoZ3UVQlbe+bQvu0O1TB3BnYHeyCtbn8Qj9hd9Hbc
 gxWQIJQG+6CRK29C0KGp4U5/kokXu7PtWdb1PWHMO+FZi5EQYq85kJx6ThmZa2MmHxtc
 AIyOZrL8VFhOPkeEy/Od0OU86oRPBemDWDcHyyOx8fC7NaOXcOqitgiVB4bP/i5QrOco
 O+BwCC9KSLE99UWmu7FrClxPZyLlV88JHnqoItR/jt5RAGYyL4CoMSmIjafJAzZZ22mR
 duqw==
X-Gm-Message-State: AB4q+uGtx2a/TygOomLlRXbGJGinLwKsjCN5m0RGw7CdmBNzlAtvIQHL
 xVm7zwHiZKluAI5UKTdVJ0PQoCT13/MmOhADEAzOYkgnV/PrD9VCVdmlo3n1HVMwc3Ye43E5Ibi
 9nU52ryERaNF6p2LKMWU5QY6gd+eFfWzcmytOkhiYi3rbf7BbZ8aDs9+N3vpxbwPywIEUBsQC3+
 NFDt9obA==
X-Gm-Gg: AZFdTZddxrvKAmtol5g/pudZHqVt6gAkwzKEKZJ3H2ffKiyqS6wHBfetBP9+1RgrooK
 P3S0eVeAQEGYk6ekCzNhVH9i5DekocjQhDfzwR3rSiFeBNIwpyNGho1OqiA3zRl764BEZ3r0CdV
 O3C+XfHdOK3hJH0bip3bjIi4r9QYgUxJFYAMaU8uETsgDmp6bNueOpPVmTsreA3CI2DX8kW0Cq+
 qfzAsxOHwC/f1YWefPRiQkJjIzVqTkDbIkupJiVWbRiXuk+hpOV+YZcizAE93L3WqlFajceMToX
 Jcr3x9p5Ad6ME+s21U1Gc9YEN7SQCpDMrxDA3AAajE6jE03O9vdWeIppPgyh0aRgYLm+qsdzEtx
 wIrsN4pC/EMAdhdGrsjDA2QBfGmEFKwBQOlAZJcHzOxTaJB9xeD9vAfL8DHIFe1aBkXwTTiissl
 gHik2PpjjCxlqEUd1rU642EngcnHlpal8eOeXY+dosamCyVagB6nKvDHeFxYou9PaiRUgQx3LT/
 FSYjtHI5j9OeYkFj2mbzIZ9nrPaXsvEj0a9ww5oBC8jhIpQzeQ5Pf3n29n9Gobd9LmHTxRR5oiW
 37BC0GTaShDi/a4cYwrWHveULAaq0khxMQ9ty+z7IaPBw/ivFloiIb6E10hqM57Tg5cbYYW5l1A
 wGyEbIDxW2zwcXjxfGzRCGsGtuW9fTN3Z5azjegSDcz7SPpZwiZoURKJtpnW38W+X4huRyh3HxS
 hveQiaYgA9h8S1nYQIFYsNiGsoKvX7WmvvTy8G
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bdcf8c1d01mr512556305e9.16.1798848902397; 
 Fri, 01 Jan 2027 16:15:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm1020684655e9.15.2027.01.01.16.15.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 16:15:02 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 2 Jan 2027 00:15:01 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2a950ac94c6a684d047cd1b1dc395e3e5a027ed4
X-Gerrit-Change-Number: 2524
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2524?usp=email>
X-Gerrit-Commit: 7b9df2df779e62f8f7462827d1ca8b998b7667e7
References: <gerrit.1798848900000.I2a950ac94c6a684d047cd1b1dc395e3e5a027ed4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4ODQ4OTAwMDAwLkkyYTk1MGFjOTRjNmE2ODRkMDQ3Y2QxYjFkYzM5NWUzZTVhMDI3ZWQ0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <eec8e9a9218379feeb06eb33622741747520ed25-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjmm5-0000000068Q-1YdU
Subject: [Openvpn-devel] [L] Change in openvpn[master]: multi: preserve
 per-client pktinfo on DCO float
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7001640808823914952=="
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7001640808823914952==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="M6dbiEnUo5g="; charset=UTF-8

--M6dbiEnUo5g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2524?usp=3Demail

to review the following change=2E
=


Change subject: multi: preserve per-client pktinfo on DCO float
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi: preserve per-cl=
ient pktinfo on DCO float

A DCO float notification carries only the new re=
mote address=2E The
multi-server handler writes it into the shared m->top=
=2Ec2=2Efrom, whose
pktinfo can belong to the last userspace UDP packet fro=
m another client=2E
multi_process_float() then copies that stale pktinfo in=
to the floated
client's context, link address, and TLS sessions=2E

Restore=
 the shared address from the floated instance before replacing its
destinat=
ion=2E This retains the instance's own local source address and
interface i=
nstead of importing another client's pktinfo=2E

The regression test leaves=
 client A's 127=2E0=2E0=2E1 in the shared pktinfo,
floats client B from por=
t 5000 to 5001, and sends through
link_socket_write_udp()=2E The UDP receiv=
er observed these source addresses:
- original: 127=2E0=2E0=2E1 instead of =
B's 127=2E0=2E0=2E2, FAIL 3/3
- fixed: 127=2E0=2E0=2E2, PASS 3/3
- one-line=
 revert: 127=2E0=2E0=2E1, FAIL 3/3

The matching-pktinfo control passed 3/3=
 in every variant=2E The OpenVPN unit
suite passed 18/18 before and 19/19 a=
fter this change=2E Compiler warnings: 0=2E

Change-Id: I2a950ac94c6a684d04=
7cd1b1dc395e3e5a027ed4
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Ass=
isted-by: Kimi Code:kimi-k3=2E1-pro
Assisted-by: Claude Code:claude-opus-5-=
5
---
M src/openvpn/multi=2Ec
M tests/unit_tests/openvpn/Makefile=2Eam
A te=
sts/unit_tests/openvpn/mock_multi_dependencies=2Ec
A tests/unit_tests/openv=
pn/test_multi=2Ec
4 files changed, 367 insertions(+), 1 deletion(-)



  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/24/2524/1

d=
iff --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec
index 43916a2=2E=
=2E31c7145 100644
--- a/src/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2Ec
@=
@ -3424,6 +3424,7 @@
         else if (dco->dco_message_type =3D=3D OVPN_CM=
D_FLOAT_PEER)
         {
             ASSERT(mi->context=2Ec2=2Elink_socket=
s[0]);
+            m->top=2Ec2=2Efrom =3D mi->context=2Ec2=2Efrom;
       =
      extract_dco_float_peer_addr(mi->context=2Ec2=2Elink_sockets[0]->info=
=2Eaf,
                                         &m->top=2Ec2=2Efrom=2Edest,=

                                         (struct sockaddr *)&dco->dco_floa=
t_peer_ss);
diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/uni=
t_tests/openvpn/Makefile=2Eam
index de498d2=2E=2E2cbe8c7 100644
--- a/tests=
/unit_tests/openvpn/Makefile=2Eam
+++ b/tests/unit_tests/openvpn/Makefile=
=2Eam
@@ -42,7 +42,7 @@
 
 if HAVE_SITNL
 if DCO_UNIT_TESTS
-test_binaries =
+=3D dco_testdriver
+test_binaries +=3D dco_testdriver multi_testdriver
 en=
dif
 endif
 
@@ -472,4 +472,30 @@
 	$(top_srcdir)/src/openvpn/platform=2Ec =
\
 	$(top_srcdir)/src/openvpn/win32-util=2Ec
 
+if HAVE_SITNL
+if DCO_UNIT_=
TESTS
+multi_testdriver_CFLAGS =3D \
+	-I$(top_srcdir)/include -I$(top_srcd=
ir)/src/compat -I$(top_srcdir)/src/openvpn \
+	@TEST_CFLAGS@ -ffunction-sec=
tions -fdata-sections
+multi_testdriver_LDFLAGS =3D @TEST_LDFLAGS@ -Wl,--gc=
-sections
+multi_testdriver_SOURCES =3D test_multi=2Ec \
+	mock_msg=2Ec moc=
k_msg=2Eh mock_multi_dependencies=2Ec mock_get_random=2Ec test_common=2Eh \=

+	mock_management=2Ec mock_win32_execve=2Ec \
+	$(top_srcdir)/src/compat/c=
ompat-strlcpy=2Ec \
+	$(top_srcdir)/src/openvpn/argv=2Ec \
+	$(top_srcdir)/=
src/openvpn/buffer=2Ec \
+	$(top_srcdir)/src/openvpn/env_set=2Ec \
+	$(top_=
srcdir)/src/openvpn/list=2Ec \
+	$(top_srcdir)/src/openvpn/mroute=2Ec \
+	$=
(top_srcdir)/src/openvpn/multi=2Ec \
+	$(top_srcdir)/src/openvpn/otime=2Ec =
\
+	$(top_srcdir)/src/openvpn/platform=2Ec \
+	$(top_srcdir)/src/openvpn/pr=
oto=2Ec \
+	$(top_srcdir)/src/openvpn/run_command=2Ec \
+	$(top_srcdir)/src=
/openvpn/socket=2Ec \
+	$(top_srcdir)/src/openvpn/socket_util=2Ec \
+	$(top=
_srcdir)/src/openvpn/win32-util=2Ec
+endif
+endif
+
 build-tests-local: $(c=
heck_PROGRAMS)
diff --git a/tests/unit_tests/openvpn/mock_multi_dependencie=
s=2Ec b/tests/unit_tests/openvpn/mock_multi_dependencies=2Ec
new file mode =
100644
index 0000000=2E=2E29e16b3
--- /dev/null
+++ b/tests/unit_tests/open=
vpn/mock_multi_dependencies=2Ec
@@ -0,0 +1,147 @@
+/*
+ *  OpenVPN -- An ap=
plication to securely tunnel IP networks
+ *             over a single UDP =
port, with support for SSL/TLS-based
+ *             session authentication=
 and key exchange,
+ *             packet encryption, packet authentication=
, and
+ *             packet compression=2E
+ *
+ *  Copyright (C) 2026 Ope=
nVPN Inc <sales@openvpn=2Enet>
+ *
+ *  This program is free software; you =
can redistribute it and/or modify
+ *  it under the terms of the GNU Genera=
l Public License version 2
+ *  as published by the Free Software Foundatio=
n=2E
+ *
+ *  This program is distributed in the hope that it will be usefu=
l,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * =
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU G=
eneral Public License for more details=2E
+ *
+ *  You should have received=
 a copy of the GNU General Public License along
+ *  with this program; if =
not, see <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_=
H
+#include "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#if defined(E=
NABLE_DCO) && ENABLE_IP_PKTINFO && defined(ENABLE_SITNL)
+#include "multi=
=2Eh"
+
+const struct session_id x_session_id_zero;
+
+int
+parse_line(cons=
t char *line, char **p, const int n, const char *file, const int line_num,
=
+           msglvl_t msglevel, struct gc_arena *gc)
+{
+    return 0;
+}
+
=
+void
+extract_dco_float_peer_addr(const sa_family_t socket_family, struct =
openvpn_sockaddr *out_osaddr,
+                            const struct soc=
kaddr *float_sa)
+{
+    memcpy(&out_osaddr->addr=2Ein4, float_sa, sizeof(s=
truct sockaddr_in));
+}
+
+const char *
+tls_common_name(const struct tls_m=
ulti *multi, const bool null)
+{
+    return NULL;
+}
+
+void
+tls_update_r=
emote_addr(struct tls_multi *multi, const struct link_socket_actual *addr)
=
+{
+    for (int i =3D 0; i < TM_SIZE; ++i)
+    {
+        for (int j =3D =
0; j < KS_SIZE; ++j)
+        {
+            struct key_state *ks =3D &mult=
i->session[i]=2Ekey[j];
+            if (link_socket_actual_defined(&ks->re=
mote_addr)
+                && !link_socket_actual_match(addr, &ks->remote_=
addr))
+            {
+                ks->remote_addr =3D *addr;
+        =
    }
+        }
+    }
+}
+
+void
+tls_session_soft_reset(struct tls_multi=
 *multi)
+{
+}
+
+bool
+cert_hash_compare(const struct cert_hash_set *chs1,=
 const struct cert_hash_set *chs2)
+{
+    return false;
+}
+
+void
+remap_=
signal(struct context *c)
+{
+}
+
+void
+print_signal(const struct signal_i=
nfo *si, const char *title, msglvl_t msglevel)
+{
+}
+
+bool
+plugin_define=
d(const struct plugin_list *pl, const int type)
+{
+    return false;
+}
+
=
+int
+plugin_call_ssl(const struct plugin_list *pl, const int type, const s=
truct argv *av,
+                struct plugin_return *pr, struct env_set *=
es, int current_cert_depth,
+                openvpn_x509_cert_t *current_c=
ert)
+{
+    return OPENVPN_PLUGIN_FUNC_SUCCESS;
+}
+
+void
+management_not=
ify_client_close(const struct management *man, struct man_def_auth_context =
*mdac,
+                               const struct env_set *es)
+{
+}
+
+v=
oid
+schedule_remove_entry(struct schedule *s, struct schedule_entry *e)
+{=

+}
+
+bool
+ifconfig_pool_release(struct ifconfig_pool *pool, ifconfig_poo=
l_handle hand, const bool hard)
+{
+    return true;
+}
+
+void
+mbuf_deref=
erence_instance(struct mbuf_set *ms, const struct multi_instance *mi)
+{
+}=

+
+void
+close_context(struct context *c, int sig, unsigned int flags)
+{
=
+}
+
+void
+multi_tcp_instance_specific_free(struct multi_instance *mi)
+{
=
+}
+
+void
+multi_tcp_dereference_instance(struct multi_io *multi_io, struc=
t multi_instance *mi)
+{
+}
+
+void
+dco_delete_iroutes(openvpn_net_ctx_t *=
net_ctx, const struct context *c)
+{
+}
+#endif
diff --git a/tests/unit_tes=
ts/openvpn/test_multi=2Ec b/tests/unit_tests/openvpn/test_multi=2Ec
new fil=
e mode 100644
index 0000000=2E=2Ef40d051
--- /dev/null
+++ b/tests/unit_tes=
ts/openvpn/test_multi=2Ec
@@ -0,0 +1,192 @@
+/*
+ *  OpenVPN -- An applicat=
ion to securely tunnel IP networks
+ *             over a single UDP port, =
with support for SSL/TLS-based
+ *             session authentication and k=
ey exchange,
+ *             packet encryption, packet authentication, and
=
+ *             packet compression=2E
+ *
+ *  Copyright (C) 2026 OpenVPN I=
nc <sales@openvpn=2Enet>
+ *
+ *  This program is free software; you can re=
distribute it and/or modify
+ *  it under the terms of the GNU General Publ=
ic License version 2
+ *  as published by the Free Software Foundation=2E
+=
 *
+ *  This program is distributed in the hope that it will be useful,
+ *=
  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCH=
ANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General=
 Public License for more details=2E
+ *
+ *  You should have received a cop=
y of the GNU General Public License along
+ *  with this program; if not, s=
ee <https://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#in=
clude "config=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include <stdarg=2E=
h>
+#include <setjmp=2Eh>
+#include <cmocka=2Eh>
+
+#include "multi=2Eh"
+#=
include "mock_msg=2Eh"
+#include "test_common=2Eh"
+
+const char *x_msg_pre=
fix;
+
+static uint64_t
+test_hash_function(const void *key, const uint8_t =
hash_key[HASH_KEY_LEN])
+{
+    return 0;
+}
+
+static bool
+test_compare_f=
unction(const void *key1, const void *key2)
+{
+    return key1 =3D=3D key2=
;
+}
+
+static void
+set_actual(struct link_socket_actual *actual, const ch=
ar *remote, uint16_t port, const char *local)
+{
+    actual->dest=2Eaddr=
=2Ein4=2Esin_family =3D AF_INET;
+    assert_int_equal(inet_pton(AF_INET, r=
emote, &actual->dest=2Eaddr=2Ein4=2Esin_addr), 1);
+    actual->dest=2Eaddr=
=2Ein4=2Esin_port =3D htons(port);
+    assert_int_equal(inet_pton(AF_INET,=
 local, &actual->pi=2Ein4=2Eipi_spec_dst), 1);
+}
+
+static void
+check_act=
ual(const struct link_socket_actual *actual, const char *local)
+{
+    cha=
r buf[INET_ADDRSTRLEN];
+    const char *source =3D inet_ntop(AF_INET, &act=
ual->pi=2Ein4=2Eipi_spec_dst, buf, sizeof(buf));
+
+    assert_non_null(sou=
rce);
+    assert_string_equal(source, local);
+}
+
+static void
+check_udp=
_source(struct multi_instance *mi, struct link_socket *sock)
+{
+    int re=
ceiver =3D socket(AF_INET, SOCK_DGRAM, 0);
+    int sender =3D socket(AF_IN=
ET, SOCK_DGRAM, 0);
+    assert_true(receiver >=3D 0);
+    assert_true(sen=
der >=3D 0);
+
+    struct sockaddr_in addr =3D { 0 };
+    addr=2Esin_fami=
ly =3D AF_INET;
+    assert_int_equal(inet_pton(AF_INET, "127=2E0=2E0=2E5",=
 &addr=2Esin_addr), 1);
+    assert_int_equal(bind(receiver, (struct sockad=
dr *)&addr, sizeof(addr)), 0);
+    socklen_t addrlen =3D sizeof(addr);
+  =
  assert_int_equal(getsockname(receiver, (struct sockaddr *)&addr, &addrlen=
), 0);
+    mi->context=2Ec2=2Efrom=2Edest=2Eaddr=2Ein4=2Esin_port =3D addr=
=2Esin_port;
+
+    struct timeval timeout =3D { =2Etv_sec =3D 1 };
+    as=
sert_int_equal(setsockopt(receiver, SOL_SOCKET, SO_RCVTIMEO, &timeout, size=
of(timeout)), 0);
+
+    struct buffer out =3D alloc_buf(1);
+    assert_tr=
ue(buf_write(&out, "x", 1));
+    sock->sd =3D sender;
+    sock->sockflags=
 =3D SF_USE_IP_PKTINFO;
+    assert_int_equal(link_socket_write_udp(sock, &=
out, &mi->context=2Ec2=2Efrom), 1);
+
+    char data;
+    struct sockaddr_=
in source =3D { 0 };
+    socklen_t sourcelen =3D sizeof(source);
+    asse=
rt_int_equal(recvfrom(receiver, &data, 1, 0, (struct sockaddr *)&source, &s=
ourcelen), 1);
+    char buf[INET_ADDRSTRLEN];
+    assert_non_null(inet_nt=
op(AF_INET, &source=2Esin_addr, buf, sizeof(buf)));
+    assert_string_equa=
l(buf, "127=2E0=2E0=2E2");
+
+    free_buf(&out);
+    close(receiver);
+  =
  close(sender);
+}
+
+static void
+run_dco_float_test(const char *shared_l=
ocal)
+{
+    struct multi_context m =3D { 0 };
+    struct multi_instance =
mi =3D { 0 };
+    struct multi_instance *instances[] =3D { &mi };
+    str=
uct tls_multi tls =3D { 0 };
+    struct link_socket sock =3D { 0 };
+    s=
truct link_socket_info info =3D { 0 };
+    struct link_socket *links[] =3D=
 { &sock };
+    struct link_socket_info *infos[] =3D { &info };
+    struc=
t link_socket_addr lsa =3D { 0 };
+    dco_context_t dco =3D { 0 };
+
+    =
m=2Einstances =3D instances;
+    m=2Emax_clients =3D 1;
+    m=2Ehash =3D =
hash_init(16, test_hash_function, mroute_addr_compare_function);
+    asser=
t_non_null(m=2Ehash);
+#ifdef ENABLE_MANAGEMENT
+    m=2Ecid_hash =3D hash_=
init(16, test_hash_function, test_compare_function);
+    assert_non_null(m=
=2Ecid_hash);
+#endif
+    m=2Etop=2Emulti =3D &m;
+
+    sock=2Einfo=2Eaf =
=3D AF_INET;
+    sock=2Einfo=2Eproto =3D PROTO_UDP;
+    info=2Elsa =3D &l=
sa;
+    mi=2Econtext=2Ec2=2Elink_sockets =3D links;
+    mi=2Econtext=2Ec2=
=2Elink_socket_infos =3D infos;
+    mi=2Econtext=2Ec2=2Etls_multi =3D &tls=
;
+
+    set_actual(&mi=2Econtext=2Ec2=2Efrom, "127=2E0=2E0=2E5", 5000, "12=
7=2E0=2E0=2E2");
+    lsa=2Eactual =3D mi=2Econtext=2Ec2=2Efrom;
+    tls=
=2Esession[TM_ACTIVE]=2Ekey[KS_PRIMARY]=2Eremote_addr =3D mi=2Econtext=2Ec2=
=2Efrom;
+    assert_true(mroute_extract_openvpn_sockaddr(&mi=2Ereal, &mi=
=2Econtext=2Ec2=2Efrom=2Edest, true));
+    assert_true(hash_add(m=2Ehash, =
&mi=2Ereal, &mi, false));
+
+    set_actual(&m=2Etop=2Ec2=2Efrom, "127=2E0=
=2E0=2E4", 4000, shared_local);
+
+    dco=2Ec =3D &m=2Etop;
+    dco=2Edco=
_message_peer_id =3D 0;
+    dco=2Edco_message_type =3D OVPN_CMD_FLOAT_PEER=
;
+    struct sockaddr_in *new_remote =3D (struct sockaddr_in *)&dco=2Edco_=
float_peer_ss;
+    new_remote->sin_family =3D AF_INET;
+    new_remote->si=
n_port =3D htons(5001);
+    assert_int_equal(inet_pton(AF_INET, "127=2E0=
=2E0=2E5", &new_remote->sin_addr), 1);
+
+    multi_process_incoming_dco(&d=
co);
+
+    assert_int_equal(ntohs(mi=2Econtext=2Ec2=2Efrom=2Edest=2Eaddr=
=2Ein4=2Esin_port), 5001);
+    check_udp_source(&mi, &sock);
+    check_ac=
tual(&mi=2Econtext=2Ec2=2Efrom, "127=2E0=2E0=2E2");
+    check_actual(&lsa=
=2Eactual, "127=2E0=2E0=2E2");
+    check_actual(&tls=2Esession[TM_ACTIVE]=
=2Ekey[KS_PRIMARY]=2Eremote_addr, "127=2E0=2E0=2E2");
+
+    hash_free(m=2E=
hash);
+#ifdef ENABLE_MANAGEMENT
+    hash_free(m=2Ecid_hash);
+#endif
+}
+=

+static void
+test_dco_float_preserves_own_pktinfo(void **state)
+{
+    r=
un_dco_float_test("127=2E0=2E0=2E1");
+}
+
+static void
+test_dco_float_mat=
ching_pktinfo(void **state)
+{
+    run_dco_float_test("127=2E0=2E0=2E2");
=
+}
+
+int
+main(void)
+{
+    openvpn_unit_test_setup();
+
+    const struc=
t CMUnitTest tests[] =3D {
+        cmocka_unit_test(test_dco_float_preserv=
es_own_pktinfo),
+        cmocka_unit_test(test_dco_float_matching_pktinfo)=
,
+    };
+
+    return cmocka_run_group_tests_name("multi", tests, NULL, N=
ULL);
+}

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/252=
4?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https=
://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchan=
ge
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I2a950ac=
94c6a684d047cd1b1dc395e3e5a027ed4
Gerrit-Change-Number: 2524
Gerrit-PatchSe=
t: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@r=
fc2549=2Eorg>

--M6dbiEnUo5g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2524?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">multi: preserve per-client pktinfo on DCO float<br><br>A DCO floa=
t notification carries only the new remote address=2E The<br>multi-server h=
andler writes it into the shared m-&gt;top=2Ec2=2Efrom, whose<br>pktinfo ca=
n belong to the last userspace UDP packet from another client=2E<br>multi_p=
rocess_float() then copies that stale pktinfo into the floated<br>client&#3=
9;s context, link address, and TLS sessions=2E<br><br>Restore the shared ad=
dress from the floated instance before replacing its<br>destination=2E This=
 retains the instance&#39;s own local source address and<br>interface inste=
ad of importing another client&#39;s pktinfo=2E<br><br>The regression test =
leaves client A&#39;s 127=2E0=2E0=2E1 in the shared pktinfo,<br>floats clie=
nt B from port 5000 to 5001, and sends through<br>link_socket_write_udp()=
=2E The UDP receiver observed these source addresses:<br>- original: 127=2E=
0=2E0=2E1 instead of B&#39;s 127=2E0=2E0=2E2, FAIL 3/3<br>- fixed: 127=2E0=
=2E0=2E2, PASS 3/3<br>- one-line revert: 127=2E0=2E0=2E1, FAIL 3/3<br><br>T=
he matching-pktinfo control passed 3/3 in every variant=2E The OpenVPN unit=
<br>suite passed 18/18 before and 19/19 after this change=2E Compiler warni=
ngs: 0=2E<br><br>Change-Id: I2a950ac94c6a684d047cd1b1dc395e3e5a027ed4<br>Si=
gned-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Kimi C=
ode:kimi-k3=2E1-pro<br>Assisted-by: Claude Code:claude-opus-5-5<br>---<br>M=
 src/openvpn/multi=2Ec<br>M tests/unit_tests/openvpn/Makefile=2Eam<br>A tes=
ts/unit_tests/openvpn/mock_multi_dependencies=2Ec<br>A tests/unit_tests/ope=
nvpn/test_multi=2Ec<br>4 files changed, 367 insertions(+), 1 deletion(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/24/2524/1</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/multi=2Ec b/src/o=
penvpn/multi=2Ec</span><br><span>index 43916a2=2E=2E31c7145 100644</span><b=
r><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=
=2Ec</span><br><span>@@ -3424,6 +3424,7 @@</span><br><span>         else if=
 (dco-&gt;dco_message_type =3D=3D OVPN_CMD_FLOAT_PEER)</span><br><span>    =
     {</span><br><span>             ASSERT(mi-&gt;context=2Ec2=2Elink_socke=
ts[0]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
m-&gt;top=2Ec2=2Efrom =3D mi-&gt;context=2Ec2=2Efrom;</span><br><span>     =
        extract_dco_float_peer_addr(mi-&gt;context=2Ec2=2Elink_sockets[0]-&=
gt;info=2Eaf,</span><br><span>                                         &amp=
;m-&gt;top=2Ec2=2Efrom=2Edest,</span><br><span>                            =
             (struct sockaddr *)&amp;dco-&gt;dco_float_peer_ss);</span><br>=
<span>diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/unit_test=
s/openvpn/Makefile=2Eam</span><br><span>index de498d2=2E=2E2cbe8c7 100644</=
span><br><span>--- a/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span=
>+++ b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>@@ -42,7 +42,=
7 @@</span><br><span> </span><br><span> if HAVE_SITNL</span><br><span> if D=
CO_UNIT_TESTS</span><br><span style=3D"color: hsl(0, 100%, 40%);">-test_bin=
aries +=3D dco_testdriver</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+test_binaries +=3D dco_testdriver multi_testdriver</span><br><span> e=
ndif</span><br><span> endif</span><br><span> </span><br><span>@@ -472,4 +47=
2,30 @@</span><br><span> 	$(top_srcdir)/src/openvpn/platform=2Ec \</span><b=
r><span> 	$(top_srcdir)/src/openvpn/win32-util=2Ec</span><br><span> </span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+if HAVE_SITNL</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+if DCO_UNIT_TESTS</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+multi_testdriver_CFLAGS =3D \</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+	-I$(top_srcdir)/include=
 -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/openvpn \</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+	@TEST_CFLAGS@ -ffunction-sections -f=
data-sections</span><br><span style=3D"color: hsl(120, 100%, 40%);">+multi_=
testdriver_LDFLAGS =3D @TEST_LDFLAGS@ -Wl,--gc-sections</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+multi_testdriver_SOURCES =3D test_multi=
=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	mock_msg=2Ec=
 mock_msg=2Eh mock_multi_dependencies=2Ec mock_get_random=2Ec test_common=
=2Eh \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	mock_managem=
ent=2Ec mock_win32_execve=2Ec \</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+	$(top_srcdir)/src/compat/compat-strlcpy=2Ec \</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/argv=2Ec =
\</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src=
/openvpn/buffer=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+	$(top_srcdir)/src/openvpn/env_set=2Ec \</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/list=2Ec \</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/mroute=
=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir=
)/src/openvpn/multi=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+	$(top_srcdir)/src/openvpn/otime=2Ec \</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/platform=2Ec \</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/p=
roto=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_sr=
cdir)/src/openvpn/run_command=2Ec \</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+	$(top_srcdir)/src/openvpn/socket=2Ec \</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/socket_util=
=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir=
)/src/openvpn/win32-util=2Ec</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+endif=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> b=
uild-tests-local: $(check_PROGRAMS)</span><br><span>diff --git a/tests/unit=
_tests/openvpn/mock_multi_dependencies=2Ec b/tests/unit_tests/openvpn/mock_=
multi_dependencies=2Ec</span><br><span>new file mode 100644</span><br><span=
>index 0000000=2E=2E29e16b3</span><br><span>--- /dev/null</span><br><span>+=
++ b/tests/unit_tests/openvpn/mock_multi_dependencies=2Ec</span><br><span>@=
@ -0,0 +1,147 @@</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN -- An ap=
plication to securely tunnel IP networks</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ *             over a single UDP port, with support fo=
r SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  =
           session authentication and key exchange,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption, packet =
authentication, and</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *             packet compression=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  Copyright (C) 2026 OpenVPN Inc &lt;sales@openvpn=2Enet&gt;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+ *  This program is free software; you can redist=
ribute it and/or modify</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *  it under the terms of the GNU General Public License version 2</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published by the =
Free Software Foundation=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This =
program is distributed in the hope that it will be useful,</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY; withou=
t even the implied warranty of</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=2E  See =
the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU General =
Public License for more details=2E</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
  You should have received a copy of the GNU General Public License along</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with this program=
; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#include &quot;config=2Eh&quot;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;=
syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if defined(ENABLE_DC=
O) &amp;&amp; ENABLE_IP_PKTINFO &amp;&amp; defined(ENABLE_SITNL)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;multi=2Eh&quot;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+const struct session_id x_session_id_z=
ero;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+parse_line(const char *line, char **p, const int n=
, const char *file, const int line_num,</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+           msglvl_t msglevel, struct gc_arena *gc)</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+extract_dco_float_peer_a=
ddr(const sa_family_t socket_family, struct openvpn_sockaddr *out_osaddr,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
       const struct sockaddr *float_sa)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    memcpy(&amp;out_osaddr-&gt;addr=2Ein4, float_sa, sizeof(struct sockad=
dr_in));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+const char *</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+tls_common_name(const struct tls_multi *multi, const bo=
ol null)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    return NULL;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+tls_updat=
e_remote_addr(struct tls_multi *multi, const struct link_socket_actual *add=
r)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    for (int i =3D 0; i &lt; TM_SIZ=
E; ++i)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        for (int j =3D 0; =
j &lt; KS_SIZE; ++j)</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   struct key_state *ks =3D &amp;multi-&gt;session[i]=2Ekey[j];</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            if (link_socket_act=
ual_defined(&amp;ks-&gt;remote_addr)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+                &amp;&amp; !link_socket_actual_match(addr,=
 &amp;ks-&gt;remote_addr))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                ks-&gt;remote_addr =3D *addr;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            }</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+tls_session_soft_reset(struct tls_multi *multi)</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+cert_hash_compare(cons=
t struct cert_hash_set *chs1, const struct cert_hash_set *chs2)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    return false;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+remap_signal(struct context =
*c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+print_signa=
l(const struct signal_info *si, const char *title, msglvl_t msglevel)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+boo=
l</span><br><span style=3D"color: hsl(120, 100%, 40%);">+plugin_defined(con=
st struct plugin_list *pl, const int type)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+int</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+plugin_call_ssl(const struct plugin_list *pl, cons=
t int type, const struct argv *av,</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+                struct plugin_return *pr, struct env_set *es=
, int current_cert_depth,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                openvpn_x509_cert_t *current_cert)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    return OPENVPN_PLUGIN_FUNC_SUCCESS;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+management_no=
tify_client_close(const struct management *man, struct man_def_auth_context=
 *mdac,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                   const struct env_set *es)</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+schedule_remove_entry(struct schedule *s, str=
uct schedule_entry *e)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+bool</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ifconfig_pool_release(struct ifconfig_pool *pool, ifconfig_pool_han=
dle hand, const bool hard)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+mbuf_dereference_instance(struct mbuf_set *ms, const struct multi_=
instance *mi)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
close_context(struct context *c, int sig, unsigned int flags)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+multi_tcp_instance_specific_=
free(struct multi_instance *mi)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+multi_tcp_dereference_instance(struct multi_io *multi_io=
, struct multi_instance *mi)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+dco_delete_iroutes(openvpn_net_ctx_t *net_ctx, const struct c=
ontext *c)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#endif</span><br><span>diff --git a/tests/uni=
t_tests/openvpn/test_multi=2Ec b/tests/unit_tests/openvpn/test_multi=2Ec</s=
pan><br><span>new file mode 100644</span><br><span>index 0000000=2E=2Ef40d0=
51</span><br><span>--- /dev/null</span><br><span>+++ b/tests/unit_tests/ope=
nvpn/test_multi=2Ec</span><br><span>@@ -0,0 +1,192 @@</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ *  OpenVPN -- An application to securely tunnel IP networ=
ks</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *             ov=
er a single UDP port, with support for SSL/TLS-based</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *             session authentication and=
 key exchange,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *   =
          packet encryption, packet authentication, and</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *             packet compression=2E</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ *  Copyright (C) 2026 OpenVPN Inc &lt;=
sales@openvpn=2Enet&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  This prog=
ram is free software; you can redistribute it and/or modify</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *  it under the terms of the GNU G=
eneral Public License version 2</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  as published by the Free Software Foundation=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+ *  This program is distributed in the hope that=
 it will be useful,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *  MERCHANTABILITY or FITNE=
SS FOR A PARTICULAR PURPOSE=2E  See the</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ *  GNU General Public License for more details=2E</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  You should have received a copy of th=
e GNU General Public License along</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+ *  with this program; if not, see &lt;https://www=2Egnu=2Eo=
rg/licenses/&gt;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#include &quot;config=2Eh&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#include &quot;syshead=2Eh&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#include &lt;stdarg=2Eh&gt;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+#include &quot;multi=2Eh&quot;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+#include &quot;mock_msg=2Eh&quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh=
&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+const char *x_msg_prefix;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+static uint64_t</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+test_hash_function(const void *key, const uint8_t=
 hash_key[HASH_KEY_LEN])</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return 0;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+test_compare_function(const void *key1, const void *key2)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    return key1 =3D=3D key2;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+set_a=
ctual(struct link_socket_actual *actual, const char *remote, uint16_t port,=
 const char *local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    actual-&gt;des=
t=2Eaddr=2Ein4=2Esin_family =3D AF_INET;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_INET, remote, &amp;a=
ctual-&gt;dest=2Eaddr=2Ein4=2Esin_addr), 1);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    actual-&gt;dest=2Eaddr=2Ein4=2Esin_port =3D ht=
ons(port);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_int_equal(inet_pton(AF_INET, local, &amp;actual-&gt;pi=2Ein4=2Eipi_spec_d=
st), 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+check_actual(const struct link_socket_actual *actual, co=
nst char *local)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char buf[INET_ADD=
RSTRLEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
char *source =3D inet_ntop(AF_INET, &amp;actual-&gt;pi=2Ein4=2Eipi_spec_dst=
, buf, sizeof(buf));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_non_nul=
l(source);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    asser=
t_string_equal(source, local);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+check_udp_source(struct multi_inst=
ance *mi, struct link_socket *sock)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  int receiver =3D socket(AF_INET, SOCK_DGRAM, 0);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    int sender =3D socket(AF_INET, SOCK_DGRA=
M, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_tr=
ue(receiver &gt;=3D 0);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    assert_true(sender &gt;=3D 0);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct sockaddr_in addr =3D { 0 };</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    addr=2Esin_family =3D AF_INET;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(inet_pton(AF_INET, &=
quot;127=2E0=2E0=2E5&quot;, &amp;addr=2Esin_addr), 1);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(bind(receiver, (str=
uct sockaddr *)&amp;addr, sizeof(addr)), 0);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    socklen_t addrlen =3D sizeof(addr);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(getsockna=
me(receiver, (struct sockaddr *)&amp;addr, &amp;addrlen), 0);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    mi-&gt;context=2Ec2=2Efrom=2E=
dest=2Eaddr=2Ein4=2Esin_port =3D addr=2Esin_port;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    struct timeval timeout =3D { =2Etv_sec =3D 1 };</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(setsockopt(=
receiver, SOL_SOCKET, SO_RCVTIMEO, &amp;timeout, sizeof(timeout)), 0);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer out =3D alloc_buf(1);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_w=
rite(&amp;out, &quot;x&quot;, 1));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    sock-&gt;sd =3D sender;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    sock-&gt;sockflags =3D SF_USE_IP_PKTINFO;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(link_=
socket_write_udp(sock, &amp;out, &amp;mi-&gt;context=2Ec2=2Efrom), 1);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char data;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    struct sockaddr_in source =3D { 0 };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    socklen_t sourcelen =
=3D sizeof(source);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(recvfrom(receiver, &amp;data, 1, 0, (struct sockaddr *=
)&amp;source, &amp;sourcelen), 1);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    char buf[INET_ADDRSTRLEN];</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_non_null(inet_ntop(AF_INET, &amp;sourc=
e=2Esin_addr, buf, sizeof(buf)));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    assert_string_equal(buf, &quot;127=2E0=2E0=2E2&quot;);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    free_buf(&amp;out);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    close(receiver);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    close(sender);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+run_dco=
_float_test(const char *shared_local)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    struct multi_context m =3D { 0 };</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    struct multi_instance mi =3D { 0 };</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    struct multi_instance *instances[=
] =3D { &amp;mi };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct tls_multi tls =3D { 0 };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct link_socket sock =3D { 0 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct link_socket_info info =3D { 0 =
};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct link_s=
ocket *links[] =3D { &amp;sock };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct link_socket_info *infos[] =3D { &amp;info };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct link_socket_ad=
dr lsa =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  dco_context_t dco =3D { 0 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    m=2E=
instances =3D instances;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    m=2Emax_clients =3D 1;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    m=2Ehash =3D hash_init(16, test_hash_function, mroute_addr_=
compare_function);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_non_null(m=2Ehash);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#ifdef ENABLE_MANAGEMENT</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    m=2Ecid_hash =3D hash_init(16, test_hash_function, test_=
compare_function);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   assert_non_null(m=2Ecid_hash);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    m=2Etop=2Emulti =3D &amp;m;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    so=
ck=2Einfo=2Eaf =3D AF_INET;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    sock=2Einfo=2Eproto =3D PROTO_UDP;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    info=2Elsa =3D &amp;lsa;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    mi=2Econtext=2Ec2=2Elink_sockets =
=3D links;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    mi=2E=
context=2Ec2=2Elink_socket_infos =3D infos;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    mi=2Econtext=2Ec2=2Etls_multi =3D &amp;tls;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    set_actual(&amp;mi=2Econtext=2Ec2=2Ef=
rom, &quot;127=2E0=2E0=2E5&quot;, 5000, &quot;127=2E0=2E0=2E2&quot;);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    lsa=2Eactual =3D mi=
=2Econtext=2Ec2=2Efrom;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    tls=2Esession[TM_ACTIVE]=2Ekey[KS_PRIMARY]=2Eremote_addr =3D mi=2Ec=
ontext=2Ec2=2Efrom;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_true(mroute_extract_openvpn_sockaddr(&amp;mi=2Ereal, &amp;mi=2Ec=
ontext=2Ec2=2Efrom=2Edest, true));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    assert_true(hash_add(m=2Ehash, &amp;mi=2Ereal, &amp;mi, =
false));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    set_actual(&amp;m=2Etop=2E=
c2=2Efrom, &quot;127=2E0=2E0=2E4&quot;, 4000, shared_local);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    dco=2Ec =3D &amp;m=2Etop;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    dco=2Edco_message_peer_id =3D 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    dco=2Edco_message_ty=
pe =3D OVPN_CMD_FLOAT_PEER;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct sockaddr_in *new_remote =3D (struct sockaddr_in *)&amp;d=
co=2Edco_float_peer_ss;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    new_remote-&gt;sin_family =3D AF_INET;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    new_remote-&gt;sin_port =3D htons(5001);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(in=
et_pton(AF_INET, &quot;127=2E0=2E0=2E5&quot;, &amp;new_remote-&gt;sin_addr)=
, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    multi_process_incoming_dco(&a=
mp;dco);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ntohs(mi=
=2Econtext=2Ec2=2Efrom=2Edest=2Eaddr=2Ein4=2Esin_port), 5001);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    check_udp_source(&amp;mi, &a=
mp;sock);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_=
actual(&amp;mi=2Econtext=2Ec2=2Efrom, &quot;127=2E0=2E0=2E2&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    check_actual(&amp;lsa=
=2Eactual, &quot;127=2E0=2E0=2E2&quot;);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    check_actual(&amp;tls=2Esession[TM_ACTIVE]=2Ekey[K=
S_PRIMARY]=2Eremote_addr, &quot;127=2E0=2E0=2E2&quot;);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    hash_free(m=2Ehash);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#ifdef ENABLE_MANAGEMENT</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    hash_free(m=2Ecid_hash);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+test_dco_float_preserv=
es_own_pktinfo(void **state)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run_d=
co_float_test(&quot;127=2E0=2E0=2E1&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_dco_float_matchi=
ng_pktinfo(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    run_dco_f=
loat_test(&quot;127=2E0=2E0=2E2&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+int</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+main(void)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    openvpn_unit_test_setup();</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    const struct CMUnitTest tests[] =3D {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_dco_float_prese=
rves_own_pktinfo),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       cmocka_unit_test(test_dco_float_matching_pktinfo),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    return cmocka_run_group_tests_name(&quot;multi&quot;, tests, NULL=
, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br=
></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2524?usp=3Demail">change 2524</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2524?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div=
>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Id: I2a950ac94c6a684d047cd1b1dc395e3e5a027ed4 <=
/div>
<div style=3D"display:none"> Gerrit-Change-Number: 2524 </div>
<div s=
tyle=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none=
"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--M6dbiEnUo5g=--


--===============7001640808823914952==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7001640808823914952==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7001640808823914952==--

