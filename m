Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC68606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=K6Kc7Aqk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GmbTDacl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JO4NRNRY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=VrRdM+qS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=drg6Y2n0oLjGIMO39gl/Ym1/dqHjubyxhpDkZBF/oaM=; b=K6Kc7Aqk41UqRd5y+JCxG7DY2o
	Ip7WVTOtFw1hdN5n6ME6/+N30UAKRIpSe0oKrXQ7Rtv4s2nxzxuualKp7tCMCvc+szrG7x3MK7KTI
	1e+sVylMG//S21AUujkQ5D7MmjeSxr+u2ZOWUEbQuz+Pf3edXU526g7lWIUxQU8IMODw=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ7Fq-0000000037O-3oPF;
	Thu, 03 Dec 2026 13:53:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ7Fp-0000000037G-122E
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/VMrLe7jl9PcUHg+mV4A58CMb/nWIsSkBl8QVh4Vmw0=; b=GmbTDaclhqNhgZVWLaIC4rSoXc
 ijyc9d5hJY7pHVZtCwPIyZnJxQq7UVXkz1eo3zymkwUIxLFffjModqztuwZqNWOcg0DNp2rdmUDfs
 +SnaZY0S22dE94IrvDJtAXI/XR1pAdppsiocS0QBfzYpoi2yDM3E1VasFO5ct6C2086s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/VMrLe7jl9PcUHg+mV4A58CMb/nWIsSkBl8QVh4Vmw0=; b=JO4NRNRY+nLK4lyzazKpq+1ssT
 wMqg7e4RhZL5xfozhHSpqOy9MYH/LT96e63+uI0XCnUQlDN/Jjb/Qs70krPtVOw3DZlEDZ1xxfr59
 8yYer43lHhiRnxEmxhKZulLhM4lzuZ02zPUMH4pH4Y6G+FZ53NbHBM33kHe6fxr3ASLg=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ7Fn-000000002hr-1osf for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:53:45 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so131610185e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796306017; x=1796910817; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/VMrLe7jl9PcUHg+mV4A58CMb/nWIsSkBl8QVh4Vmw0=;
 b=VrRdM+qSAplg4LXzFOon5M0f7uzLc5jn75/9dV2A9QU1QZ+EIal9n9TmS3416JGi8C
 OQnGp0kB3KgCJJ6sIU3x7q+zyl1aLyfMHYh3RhLG/RR2JjgCvG0kpUGPfA2Qf3BYbFmq
 3DoRwk8D4xM6H/GY2ZAsK2cVglEcu4hheL1aA5p6DR1I424zjdmkcZ6wgGCIjuUye8+m
 b+UMg/nKB2wNB7lCY0h+anjppQzf7SRmEcCy793lzc2qshhU1C2ldw0KyKxRviX6LfQS
 bPz1Dohv/f+h7iN8glEVRMXUhR1nmiZMqmyN1oroiZc+dn7RtkcdN98/RoxSn/XVhvOH
 htEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306017; x=1796910817;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/VMrLe7jl9PcUHg+mV4A58CMb/nWIsSkBl8QVh4Vmw0=;
 b=p8vU/2ehN0+gyCBrGyYujVnZgF155a5KWhi8CtDdXmwddY+5uZ2Tf1bLpPNFUGVppg
 r5rsWAXIDbyM6VdPAztzDPRqm4sC9wnk1KuLdYtQIL3UHgf1taeR2CWz4uHkPuZqrOmM
 5xvPsOVVTenv6yKzQNYV9aFEewbhiBfVjlwIxIcCjtIBj2bwwn9w+yKSD30f99xkw7QQ
 zsS/EoK0RVqjT1M7Sa5z866CKceUf7GFtmxkD4gd91OF0jJ5PDZ8cL0yrx3g85ohDqaf
 a5d63ieDJ0/CpHuVT0adKbOxfEadTi90J5QtTGH+u6WYa5D37kfYppx2EArZKnpdI93K
 bwEQ==
X-Gm-Message-State: APuU4Z+vNR26HKHjiDoGeQ4lrdUA+35qOrCXRRf8ln5kBhARkHra1Ter
 8xFVJMUTsZTZqmmS0ta8IaEC7dgX6T0yCvVQOX/Kv6Nd+0WWAV9mqhdiYuMhGmcZU3ZHy+QU6Im
 liSXIF/5dR/Tgp7wxAHfxjK4X6HOWvJOV5zJ4xh5hkpWiwXrXynpRjWycpu4G0FI1NbqXNJ3h+n
 mRXTkDIg==
X-Gm-Gg: AZFdTZcaov0onTeVlL4rzyYLHELeqovnPZyScPsVt83ALKHAAMqT1ORdJtWytb9EOfp
 jEV0UZeqTLAnRkegtr36cZvnpwR/Gp+Quw/FZGozBUCwi8guMQd8dHvF8X9mOTxplL/Wko3Ye4h
 8lu6D6W5O1DEvSVw6iB545ww2b7dYFMxPS/D91IRy5vFOEsa3bM6pDkUZEOWbsvh8hZpix2hxAs
 bUjhUrSjMJ+t265Xkw0LclOz5zhmhdz4RxsQTI/sEsb8bFxxuBIyrLVHFShZobOoPw6YwB0LBUe
 lAID13vMZ7Qh8kLGtBTa9ZihXSNI735s06BMGbxoB0uOgumjZAGH3LFQdKyUJ1mXWIr74SB0w52
 t7S+lWkOeSXXjnpXfMo27Zq63HS+V4GYQeg+cwkUQgDncfBxstRu2wGdO5y0J27hVOQX4KJHpwJ
 mL6D0g7I8P1dkRUONoi6TTx7oa1qsyU0qKTRuCczYbXoqS1zfWj51Eg3ppiY1xUzgXewl6OQjTB
 B9tcjBy3aSW2F0BSVANvC4KPkhULNaQAtwPVaaDecglihur0rr5aWzPsVN0jFNQyc7KKWZEwFJD
 SVulFpPEoqbs/JVK9mM7VUT0k+rVUg99rvhSXMeRhgLfEKd0H5ZBaza/oMDotmyiO/V1U8NMhIH
 xHrWp43LfZOSodXdcdcKZUOn3ju15jZO5xYdg4aUSkPGdPWbmFDwEWLwfMSLsBM5b145YZ+du/3
 7XG68wW09Hwl7mxBk=
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id
 5b1f17b1804b1-4bbc0b76e34mr300226075e9.2.1796306016334; 
 Thu, 03 Dec 2026 05:53:36 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm78749191f8f.34.2026.12.03.05.53.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:53:35 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:53:33 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 18
X-Gerrit-Change-Id: I307e64079f436aa782f7e24bfff665a545ad2fa0
X-Gerrit-Change-Number: 1852
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1852?usp=email>
X-Gerrit-Commit: bf8df794e0d68a746e07ff0f7060b3b6880d21d2
In-Reply-To: <gerrit.1787327336000.I307e64079f436aa782f7e24bfff665a545ad2fa0@gerrit.openvpn.net>
References: <gerrit.1787327336000.I307e64079f436aa782f7e24bfff665a545ad2fa0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg3MzI3MzM2MDAwLkkzMDdlNjQwNzlmNDM2YWE3ODJmN2UyNGJmZmY2NjVhNTQ1YWQyZmEwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <95611f3a8fd166e4ffe16b56455fddc0cfa5a8a3-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ7Fn-000000002hr-1osf
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add unix-script
 functionality to the --management feature
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5301640291168641075=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5301640291168641075==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JBFJe8ld7lk="; charset=UTF-8

--JBFJe8ld7lk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, R=C4=83zvan Cojoca=
ru=2E

Hello Frank Lichtenheld, R=C4=83zvan Cojocaru, 

I'd like you to ree=
xamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1852?usp=3Demail

to look at the new patch set (#18)=2E


Change subje=
ct: Add unix-script functionality to the --management feature
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Add unix-script functiona=
lity to the --management feature

This allows a script that handles managem=
ent input/output to
be started alongside OpenVPN simpler in small deploymen=
ts=2E

Change-Id: I307e64079f436aa782f7e24bfff665a545ad2fa0
Signed-off-by: =
Arne Schwabe <arne@rfc2549=2Eorg>
---
M doc/man-sections/management-options=
=2Erst
M doc/management-notes=2Etxt
M src/openvpn/init=2Ec
M src/openvpn/ma=
nage=2Ec
M src/openvpn/manage=2Eh
M src/openvpn/options=2Ec
M src/openvpn/o=
ptions=2Eh
7 files changed, 122 insertions(+), 9 deletions(-)


  git pull =
ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/52/1852/18

diff --=
git a/doc/man-sections/management-options=2Erst b/doc/man-sections/manageme=
nt-options=2Erst
index ba0468b=2E=2E315e567 100644
--- a/doc/man-sections/m=
anagement-options=2Erst
+++ b/doc/man-sections/management-options=2Erst
@@ =
-14,6 +14,7 @@
     management socket-name unix pw-file  # (recommended)
  =
   management IP port                   # (INSECURE)
     management IP por=
t pw-file           #
+    management script unix-script
 
   ``pw-file``, =
if specified, is a password file where the password must
   be on first lin=
e=2E Instead of a filename it can use the keyword stdin
@@ -25,6 +26,14 @@
=
   ``--management-client-user`` and ``--management-client-group``
   direct=
ives to restrict access=2E
 
+  When the variant :code:`unix-script` is use=
d, OpenVPN will start the
+  specified script on startup and enable ``--man=
agement-hold``=2E
+  OpenVPN will generate a random path for the unix socke=
t
+  and management password=2E These are passed as environment
+  variable=
s :code:`MANAGEMENT_SOCKET`, :code:`MANAGEMENT_PASSWORD`
+  to the script w=
hen being started=2E When OpenVPN terminates it sends
+  a :code:`SIGINT` s=
ignal to the running script=2E
+
   The management interface provides a spe=
cial mode where the TCP
   management link can operate over the tunnel itse=
lf=2E To enable this mode,
   set IP to ``tunnel``=2E Tunnel mode will caus=
e the management interface to
@@ -127,10 +136,11 @@
   (client-only)=2E
 
 =
--management-signal
-  Send SIGUSR1 signal to OpenVPN if management session=
 disconnects=2E This
-  is useful when you wish to disconnect an OpenVPN se=
ssion on user logoff=2E
-  For ``--management-client`` this option is not n=
eeded since a disconnect
-  will always generate a :code:`SIGTERM`=2E
+  Se=
nd :code:`SIGUSR1` signal to OpenVPN if management session disconnects=2E
+=
  This is useful when you wish to disconnect an OpenVPN session on user
+  =
logoff=2E For ``--management-client`` or ``--management`` with
+  :code:`un=
ix-script` this option has no effect since a disconnect will
+  always trig=
ger sending a :code:`SIGTERM`=2E
 
 --management-up-down
   Report tunnel u=
p/down events to management interface=2E
diff --git a/doc/management-notes=
=2Etxt b/doc/management-notes=2Etxt
index 8c8c52e=2E=2E05f5eb3 100644
--- a=
/doc/management-notes=2Etxt
+++ b/doc/management-notes=2Etxt
@@ -35,6 +35,1=
0 @@
 you can telnet to the management port (make sure to use
 a telnet cli=
ent which understands "raw" mode)=2E
 
+When password authentication is ena=
bled, the management interface
+will require sending the password on its ow=
n line after establishing
+the connection=2E
+
 Once connected to the manag=
ement port, you can use
 the "help" command to list all commands=2E
 
diff =
--git a/src/openvpn/init=2Ec b/src/openvpn/init=2Ec
index 49fcaf6=2E=2Ef0a2=
461 100644
--- a/src/openvpn/init=2Ec
+++ b/src/openvpn/init=2Ec
@@ -4275,1=
9 +4275,60 @@
     }
 }
 
+static void
+run_management_script(const struct =
context *c)
+{
+#if UNIX_SOCK_SUPPORT
+    struct gc_arena gc =3D gc_new();=

+    struct argv argv =3D argv_new();
+    struct env_set *env =3D env_set=
_create(&gc);
+
+    setenv_str(env, "MANAGEMENT_PASSWORD", management->set=
tings=2Eup=2Epassword);
+    setenv_str(env, "MANAGEMENT_SOCKET", c->option=
s=2Emanagement_addr);
+
+    argv_parse_cmd(&argv, c->options=2Emanagement_=
script);
+
+    const unsigned int flags =3D S_NOWAITPID | S_SCRIPT | S_FAT=
AL;
+    int *pid =3D &management->connection=2Eunix_script_pid;
+    const=
 char *msg_prefix =3D "ERROR: Failed running management unix-script: ";
+  =
  *pid =3D openvpn_execve_check(&argv, env, flags, msg_prefix);
+
+    if (=
!openvpn_waitpid_check(*pid, msg_prefix, M_FATAL))
+    {
+        *pid =3D=
 0;
+    }
+
+    argv_free(&argv);
+    gc_free(&gc);
+#else
+    msg(M_FA=
TAL, "ERROR: Management unix-socket support is not available on this platfo=
rm");
+#endif
+}
+
 bool
 open_management(struct context *c)
 {
     /* ini=
tialize management layer */
     if (management)
     {
+        unsigned i=
nt flags =3D c->options=2Emanagement_flags;
+        if (flags & MF_UNIX_SO=
CK_SCRIPT)
+        {
+            /* This creates a filename that should b=
e unguessable */
+            char sockname[64] =3D { 0 };
+            snp=
rintf(sockname, sizeof(sockname),
+                     PACKAGE_NAME "_omi_=
%016" PRIx64 "=2Esock", get_random());
+
+            c->options=2Emanageme=
nt_addr =3D platform_gen_path(c->options=2Etmp_dir, sockname, &c->gc);
+   =
     }
+
         if (c->options=2Emanagement_addr)
         {
-           =
 unsigned int flags =3D c->options=2Emanagement_flags;
             if (c->=
options=2Emode =3D=3D MODE_SERVER)
             {
                 flags |=
=3D MF_SERVER;
             }
+
             if (management_open(
         =
            management, c->options=2Emanagement_addr, c->options=2Emanageme=
nt_port,
                     c->options=2Emanagement_user_pass, c->options=
=2Emanagement_client_user,
@@ -4299,6 +4340,11 @@
                         =
             NULL);
             }
 
+            if (flags & MF_UNIX_SOCK_=
SCRIPT)
+            {
+                run_management_script(c);
+        =
    }
+
             /* initial management hold, called early, before first=
 context initialization */
             do_hold(0);
             if (IS_SIG=
(c))
diff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 8c3=
0a13=2E=2E25f65e5 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/man=
age=2Ec
@@ -49,6 +49,8 @@
 
 #include "memdbg=2Eh"
 #include "ssl_ncp=2Eh"
=
+#include "run_command=2Eh"
+
 
 #ifdef ENABLE_PKCS11
 #include "pkcs11=2Eh=
"
@@ -339,7 +341,8 @@
 man_delete_unix_socket(const struct management *man)=

 {
 #if UNIX_SOCK_SUPPORT
-    if ((man->settings=2Eflags & (MF_UNIX_SOCK =
| MF_CONNECT_AS_CLIENT)) =3D=3D MF_UNIX_SOCK)
+    if ((man->settings=2Efla=
gs & (MF_UNIX_SOCK | MF_CONNECT_AS_CLIENT)) =3D=3D MF_UNIX_SOCK
+        ||=
 man->settings=2Eflags & MF_UNIX_SOCK_SCRIPT)
     {
         socket_delete=
_unix(&man->settings=2Elocal_unix);
     }
@@ -2297,6 +2300,12 @@
         =
    }
         }
 
+        if (man->settings=2Eflags & MF_UNIX_SOCK_SCRIPT=
 && !man_password_needed(man))
+        {
+            msg(D_MANAGEMENT, "M=
ANAGEMENT: Triggering exit on unix-script disconnect");
+            throw_=
signal_soft(SIGTERM, "management-exit");
+        }
+
         if (man->set=
tings=2Eflags & MF_CONNECT_AS_CLIENT)
         {
             msg(D_MANAGEM=
ENT, "MANAGEMENT: Triggering management exit");
@@ -2743,6 +2752,15 @@
    =
     {
             get_user_pass(&ms->up, pass_file, "Management", GET_USE=
R_PASS_PASSWORD_ONLY);
         }
+        else if (ms->flags & MF_UNIX_SOC=
K_SCRIPT)
+        {
+            /* Set random password=2E The password is=
 only
+             * alphanumerical [0-9a-f] but still has 128 bit of rand=
omness,
+             * which is more than enough */
+            snprintf(=
ms->up=2Epassword, sizeof(ms->up=2Epassword),
+                     "%" PRI=
x64 "%" PRIx64, get_random(), get_random());
+            ms->up=2Edefined =
=3D true;
+        }
 
 #if UNIX_SOCK_SUPPORT
         /*
@@ -2888,6 +2906,=
13 @@
         man_close_socket(man, mc->sd_cli);
     }
 
+#if UNIX_SOCK_S=
UPPORT
+    if (mc->unix_script_pid)
+    {
+        kill(mc->unix_script_p=
id, SIGINT);
+    }
+#endif
+
     command_line_free(mc->in);
     buffer_l=
ist_free(mc->out);
 
@@ -3569,6 +3594,19 @@
                 break;
       =
      }
 
+#if UNIX_SOCK_SUPPORT
+            /* if unix-script is in use, =
the script might have exited
+             * while we are waiting for it to=
 connect */
+            const char *msg_prefix =3D "ERROR: Failed running =
management unix-script: ";
+
+            if (man->connection=2Eunix_script=
_pid
+                && !openvpn_waitpid_check(man->connection=2Eunix_scri=
pt_pid, msg_prefix, M_FATAL))
+            {
+                status =3D -1=
;
+                break;
+            }
+#endif
+
             if (status =
> 0)
             {
                 break;
diff --git a/src/openvpn/manage=
=2Eh b/src/openvpn/manage=2Eh
index 7f26a35=2E=2Eea20134 100644
--- a/src/o=
penvpn/manage=2Eh
+++ b/src/openvpn/manage=2Eh
@@ -42,6 +42,7 @@
 #define M=
F_EXTERNAL_CERT          (1u << 15)
 #define MF_EXTERNAL_KEY_PSSPAD    (1u =
<< 16)
 #define MF_EXTERNAL_KEY_DIGEST    (1u << 17)
+#define MF_UNIX_SOCK_=
SCRIPT       (1u << 18)
 
 #ifdef ENABLE_MANAGEMENT
 
@@ -336,6 +337,9 @@
 =
    int fdtosend;
     int lastfdreceived;
 #endif
+#if UNIX_SOCK_SUPPORT
+=
    pid_t unix_script_pid;
+#endif
     int client_version;
 };
 
diff --gi=
t a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index 1e0b4d8=2E=2E64=
19598 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@=
 -1677,7 +1677,7 @@
      * Check for consistency of management options
   =
   */
 #ifdef ENABLE_MANAGEMENT
-    if (!options->management_addr
+    if =
(!options->management_addr && !(options->management_flags & MF_UNIX_SOCK_SC=
RIPT)
         && (options->management_flags
             || options->manag=
ement_log_history_cache !=3D defaults=2Emanagement_log_history_cache))
    =
 {
@@ -4172,7 +4172,7 @@
     else if (streq(p[0], "management") && p[1] &&=
 p[2] && !p[4])
     {
         VERIFY_PERMISSION(OPT_P_GENERAL);
-        =
if (streq(p[2], "unix"))
+        if (streq(p[2], "unix") || streq(p[2], "u=
nix-script"))
         {
 #if UNIX_SOCK_SUPPORT
             options->manag=
ement_flags |=3D MF_UNIX_SOCK;
@@ -4182,7 +4182,16 @@
 #endif
         }
 
=
-        options->management_addr =3D p[1];
+        if (streq(p[2], "unix-=
script"))
+        {
+            options->management_flags |=3D MF_UNIX_SO=
CK_SCRIPT | MF_HOLD;
+            set_user_script(options, &options->manage=
ment_script, p[1],
+                            "management unix-script", f=
alse);
+        }
+        else
+        {
+            options->management=
_addr =3D p[1];
+        }
         options->management_port =3D p[2];
    =
     if (p[3])
         {
diff --git a/src/openvpn/options=2Eh b/src/openvp=
n/options=2Eh
index 0112c5f=2E=2E0512535 100644
--- a/src/openvpn/options=
=2Eh
+++ b/src/openvpn/options=2Eh
@@ -450,6 +450,8 @@
     const char *man=
agement_addr;
     const char *management_port;
     const char *management=
_user_pass;
+    /** Script executed to talk to the management interface */=

+    const char *management_script;
     int management_log_history_cache;=

     int management_echo_buffer_size;
     int management_state_buffer_siz=
e;

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1852?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I307e64079f=
436aa782f7e24bfff665a545ad2fa0
Gerrit-Change-Number: 1852
Gerrit-PatchSet: =
18
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc=
@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--JBFJe8ld7lk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, R=C4=83zvan Cojocaru=2E </p>
<p>Ar=
ne Schwabe <strong>uploaded patch set #18</strong> to this change=2E</p><p>=
<a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1852?usp=3Demail">Vie=
w Change</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;">Add unix-script functionality to the --manage=
ment feature<br><br>This allows a script that handles management input/outp=
ut to<br>be started alongside OpenVPN simpler in small deployments=2E<br><b=
r>Change-Id: I307e64079f436aa782f7e24bfff665a545ad2fa0<br>Signed-off-by: Ar=
ne Schwabe &lt;arne@rfc2549=2Eorg&gt;<br>---<br>M doc/man-sections/manageme=
nt-options=2Erst<br>M doc/management-notes=2Etxt<br>M src/openvpn/init=2Ec<=
br>M src/openvpn/manage=2Ec<br>M src/openvpn/manage=2Eh<br>M src/openvpn/op=
tions=2Ec<br>M src/openvpn/options=2Eh<br>7 files changed, 122 insertions(+=
), 9 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: =
monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvp=
n=2Enet:29418/openvpn refs/changes/52/1852/18</pre><pre style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/doc/man-=
sections/management-options=2Erst b/doc/man-sections/management-options=2Er=
st</span><br><span>index ba0468b=2E=2E315e567 100644</span><br><span>--- a/=
doc/man-sections/management-options=2Erst</span><br><span>+++ b/doc/man-sec=
tions/management-options=2Erst</span><br><span>@@ -14,6 +14,7 @@</span><br>=
<span>     management socket-name unix pw-file  # (recommended)</span><br><=
span>     management IP port                   # (INSECURE)</span><br><span=
>     management IP port pw-file           #</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    management script unix-script</span><br><span>=
 </span><br><span>   ``pw-file``, if specified, is a password file where th=
e password must</span><br><span>   be on first line=2E Instead of a filenam=
e it can use the keyword stdin</span><br><span>@@ -25,6 +26,14 @@</span><br=
><span>   ``--management-client-user`` and ``--management-client-group``</s=
pan><br><span>   directives to restrict access=2E</span><br><span> </span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  When the variant :code:`u=
nix-script` is used, OpenVPN will start the</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+  specified script on startup and enable ``--manage=
ment-hold``=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Ope=
nVPN will generate a random path for the unix socket</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+  and management password=2E These are pa=
ssed as environment</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  variables :code:`MANAGEMENT_SOCKET`, :code:`MANAGEMENT_PASSWORD`</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  to the script when being s=
tarted=2E When OpenVPN terminates it sends</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+  a :code:`SIGINT` signal to the running script=2E</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>   T=
he management interface provides a special mode where the TCP</span><br><sp=
an>   management link can operate over the tunnel itself=2E To enable this =
mode,</span><br><span>   set IP to ``tunnel``=2E Tunnel mode will cause the=
 management interface to</span><br><span>@@ -127,10 +136,11 @@</span><br><s=
pan>   (client-only)=2E</span><br><span> </span><br><span> --management-sig=
nal</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  Send SIGUSR1 sig=
nal to OpenVPN if management session disconnects=2E This</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-  is useful when you wish to disconnect =
an OpenVPN session on user logoff=2E</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-  For ``--management-client`` this option is not needed sinc=
e a disconnect</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  will =
always generate a :code:`SIGTERM`=2E</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  Send :code:`SIGUSR1` signal to OpenVPN if management ses=
sion disconnects=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
  This is useful when you wish to disconnect an OpenVPN session on user</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  logoff=2E For ``--man=
agement-client`` or ``--management`` with</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+  :code:`unix-script` this option has no effect since=
 a disconnect will</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 always trigger sending a :code:`SIGTERM`=2E</span><br><span> </span><br><s=
pan> --management-up-down</span><br><span>   Report tunnel up/down events t=
o management interface=2E</span><br><span>diff --git a/doc/management-notes=
=2Etxt b/doc/management-notes=2Etxt</span><br><span>index 8c8c52e=2E=2E05f5=
eb3 100644</span><br><span>--- a/doc/management-notes=2Etxt</span><br><span=
>+++ b/doc/management-notes=2Etxt</span><br><span>@@ -35,6 +35,10 @@</span>=
<br><span> you can telnet to the management port (make sure to use</span><b=
r><span> a telnet client which understands &quot;raw&quot; mode)=2E</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+When pass=
word authentication is enabled, the management interface</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+will require sending the password on i=
ts own line after establishing</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+the connection=2E</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span> Once connected to the management port, you can u=
se</span><br><span> the &quot;help&quot; command to list all commands=2E</s=
pan><br><span> </span><br><span>diff --git a/src/openvpn/init=2Ec b/src/ope=
nvpn/init=2Ec</span><br><span>index 49fcaf6=2E=2Ef0a2461 100644</span><br><=
span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec<=
/span><br><span>@@ -4275,19 +4275,60 @@</span><br><span>     }</span><br><s=
pan> }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+run=
_management_script(const struct context *c)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+#if UNIX_SOCK_SUPPORT</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    struct argv argv =3D argv_new();</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct env_set *env =3D env_s=
et_create(&amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    setenv_str(env,=
 &quot;MANAGEMENT_PASSWORD&quot;, management-&gt;settings=2Eup=2Epassword);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    setenv_str(env,=
 &quot;MANAGEMENT_SOCKET&quot;, c-&gt;options=2Emanagement_addr);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    argv_parse_cmd(&amp;argv, c-&gt;options=2Ema=
nagement_script);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const unsigned in=
t flags =3D S_NOWAITPID | S_SCRIPT | S_FATAL;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    int *pid =3D &amp;management-&gt;connection=
=2Eunix_script_pid;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const char *msg_prefix =3D &quot;ERROR: Failed running management unix-=
script: &quot;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
*pid =3D openvpn_execve_check(&amp;argv, env, flags, msg_prefix);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    if (!openvpn_waitpid_check(*pid, msg_prefix,=
 M_FATAL))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        *pid =3D 0;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    argv_free(&amp;argv);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#else</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    msg(M_FATAL, &quot;ERROR: Management unix-socket support i=
s not available on this platform&quot;);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span> bool</span><br><span> open_management(struct context *c)</span><br>=
<span> {</span><br><span>     /* initialize management layer */</span><br><=
span>     if (management)</span><br><span>     {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        unsigned int flags =3D c-&gt;options=
=2Emanagement_flags;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        if (flags &amp; MF_UNIX_SOCK_SCRIPT)</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            /* This creates a filename that should be ungue=
ssable */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  char sockname[64] =3D { 0 };</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+            snprintf(sockname, sizeof(sockname),</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+                     PACKAGE_NAME &=
quot;_omi_%016&quot; PRIx64 &quot;=2Esock&quot;, get_random());</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            c-&gt;options=2Emanagement_addr =3D pl=
atform_gen_path(c-&gt;options=2Etmp_dir, sockname, &amp;c-&gt;gc);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         if (c-&gt;op=
tions=2Emanagement_addr)</span><br><span>         {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            unsigned int flags =3D c-&gt;op=
tions=2Emanagement_flags;</span><br><span>             if (c-&gt;options=2E=
mode =3D=3D MODE_SERVER)</span><br><span>             {</span><br><span>   =
              flags |=3D MF_SERVER;</span><br><span>             }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>           =
  if (management_open(</span><br><span>                     management, c-&=
gt;options=2Emanagement_addr, c-&gt;options=2Emanagement_port,</span><br><s=
pan>                     c-&gt;options=2Emanagement_user_pass, c-&gt;option=
s=2Emanagement_client_user,</span><br><span>@@ -4299,6 +4340,11 @@</span><b=
r><span>                                      NULL);</span><br><span>      =
       }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            if (flags &amp; MF_UNIX_SOCK_SCRIPT)</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+                run_management_script(c);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>            =
 /* initial management hold, called early, before first context initializat=
ion */</span><br><span>             do_hold(0);</span><br><span>           =
  if (IS_SIG(c))</span><br><span>diff --git a/src/openvpn/manage=2Ec b/src/=
openvpn/manage=2Ec</span><br><span>index 8c30a13=2E=2E25f65e5 100644</span>=
<br><span>--- a/src/openvpn/manage=2Ec</span><br><span>+++ b/src/openvpn/ma=
nage=2Ec</span><br><span>@@ -49,6 +49,8 @@</span><br><span> </span><br><spa=
n> #include &quot;memdbg=2Eh&quot;</span><br><span> #include &quot;ssl_ncp=
=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include =
&quot;run_command=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span> </span><br><span> #ifdef ENABLE_PKCS11</span><br>=
<span> #include &quot;pkcs11=2Eh&quot;</span><br><span>@@ -339,7 +341,8 @@<=
/span><br><span> man_delete_unix_socket(const struct management *man)</span=
><br><span> {</span><br><span> #if UNIX_SOCK_SUPPORT</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    if ((man-&gt;settings=2Eflags &amp; (MF=
_UNIX_SOCK | MF_CONNECT_AS_CLIENT)) =3D=3D MF_UNIX_SOCK)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if ((man-&gt;settings=2Eflags &amp=
; (MF_UNIX_SOCK | MF_CONNECT_AS_CLIENT)) =3D=3D MF_UNIX_SOCK</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        || man-&gt;settings=2Eflag=
s &amp; MF_UNIX_SOCK_SCRIPT)</span><br><span>     {</span><br><span>       =
  socket_delete_unix(&amp;man-&gt;settings=2Elocal_unix);</span><br><span> =
    }</span><br><span>@@ -2297,6 +2300,12 @@</span><br><span>             }=
</span><br><span>         }</span><br><span> </span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        if (man-&gt;settings=2Eflags &amp; MF_UNI=
X_SOCK_SCRIPT &amp;&amp; !man_password_needed(man))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(D_MANAGEMENT, &quot;MANAGEMENT: Tri=
ggering exit on unix-script disconnect&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            throw_signal_soft(SIGTERM, &quot;man=
agement-exit&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span>         if (man-&gt;settings=2Eflags &amp; MF_CONNECT_AS_CLIENT)</=
span><br><span>         {</span><br><span>             msg(D_MANAGEMENT, &q=
uot;MANAGEMENT: Triggering management exit&quot;);</span><br><span>@@ -2743=
,6 +2752,15 @@</span><br><span>         {</span><br><span>             get_=
user_pass(&amp;ms-&gt;up, pass_file, &quot;Management&quot;, GET_USER_PASS_=
PASSWORD_ONLY);</span><br><span>         }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        else if (ms-&gt;flags &amp; MF_UNIX_SOCK_SCR=
IPT)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            /* Set random=
 password=2E The password is only</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+             * alphanumerical [0-9a-f] but still has 128 bit =
of randomness,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
        * which is more than enough */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            snprintf(ms-&gt;up=2Epassword, sizeof(ms-&gt=
;up=2Epassword),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                  &quot;%&quot; PRIx64 &quot;%&quot; PRIx64, get_random(), =
get_random());</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       ms-&gt;up=2Edefined =3D true;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span> </span><br><span> #if UNIX_SOCK=
_SUPPORT</span><br><span>         /*</span><br><span>@@ -2888,6 +2906,13 @@=
</span><br><span>         man_close_socket(man, mc-&gt;sd_cli);</span><br><=
span>     }</span><br><span> </span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+#if UNIX_SOCK_SUPPORT</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    if (mc-&gt;unix_script_pid)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        kill(mc-&gt;unix_script_pid, SIGINT);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span>     command_line_free(mc-&gt;in);</span><br><spa=
n>     buffer_list_free(mc-&gt;out);</span><br><span> </span><br><span>@@ -=
3569,6 +3594,19 @@</span><br><span>                 break;</span><br><span>=
             }</span><br><span> </span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#if UNIX_SOCK_SUPPORT</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            /* if unix-script is in use, the script might ha=
ve exited</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
   * while we are waiting for it to connect */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            const char *msg_prefix =3D &quot;ERR=
OR: Failed running management unix-script: &quot;;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            if (man-&gt;connection=2Eunix_script_pid</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                &amp;&amp; !op=
envpn_waitpid_check(man-&gt;connection=2Eunix_script_pid, msg_prefix, M_FAT=
AL))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                statu=
s =3D -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
      break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         =
    if (status &gt; 0)</span><br><span>             {</span><br><span>     =
            break;</span><br><span>diff --git a/src/openvpn/manage=2Eh b/sr=
c/openvpn/manage=2Eh</span><br><span>index 7f26a35=2E=2Eea20134 100644</spa=
n><br><span>--- a/src/openvpn/manage=2Eh</span><br><span>+++ b/src/openvpn/=
manage=2Eh</span><br><span>@@ -42,6 +42,7 @@</span><br><span> #define MF_EX=
TERNAL_CERT          (1u &lt;&lt; 15)</span><br><span> #define MF_EXTERNAL_=
KEY_PSSPAD    (1u &lt;&lt; 16)</span><br><span> #define MF_EXTERNAL_KEY_DIG=
EST    (1u &lt;&lt; 17)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+#define MF_UNIX_SOCK_SCRIPT       (1u &lt;&lt; 18)</span><br><span> </s=
pan><br><span> #ifdef ENABLE_MANAGEMENT</span><br><span> </span><br><span>@=
@ -336,6 +337,9 @@</span><br><span>     int fdtosend;</span><br><span>     =
int lastfdreceived;</span><br><span> #endif</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#if UNIX_SOCK_SUPPORT</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    pid_t unix_script_pid;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span>     int client_ve=
rsion;</span><br><span> };</span><br><span> </span><br><span>diff --git a/s=
rc/openvpn/options=2Ec b/src/openvpn/options=2Ec</span><br><span>index 1e0b=
4d8=2E=2E6419598 100644</span><br><span>--- a/src/openvpn/options=2Ec</span=
><br><span>+++ b/src/openvpn/options=2Ec</span><br><span>@@ -1677,7 +1677,7=
 @@</span><br><span>      * Check for consistency of management options</sp=
an><br><span>      */</span><br><span> #ifdef ENABLE_MANAGEMENT</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-    if (!options-&gt;management_a=
ddr</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (!options=
-&gt;management_addr &amp;&amp; !(options-&gt;management_flags &amp; MF_UNI=
X_SOCK_SCRIPT)</span><br><span>         &amp;&amp; (options-&gt;management_=
flags</span><br><span>             || options-&gt;management_log_history_ca=
che !=3D defaults=2Emanagement_log_history_cache))</span><br><span>     {</=
span><br><span>@@ -4172,7 +4172,7 @@</span><br><span>     else if (streq(p[=
0], &quot;management&quot;) &amp;&amp; p[1] &amp;&amp; p[2] &amp;&amp; !p[4=
])</span><br><span>     {</span><br><span>         VERIFY_PERMISSION(OPT_P_=
GENERAL);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (=
streq(p[2], &quot;unix&quot;))</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (streq(p[2], &quot;unix&quot;) || streq(p[2], &quot;u=
nix-script&quot;))</span><br><span>         {</span><br><span> #if UNIX_SOC=
K_SUPPORT</span><br><span>             options-&gt;management_flags |=3D MF=
_UNIX_SOCK;</span><br><span>@@ -4182,7 +4182,16 @@</span><br><span> #endif<=
/span><br><span>         }</span><br><span> </span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        options-&gt;management_addr =3D p[1];</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        if (streq(p[2], &q=
uot;unix-script&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      options-&gt;management_flags |=3D MF_UNIX_SOCK_SCRIPT | MF_HOLD;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+            set_user_scr=
ipt(options, &amp;options-&gt;management_script, p[1],</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                            &quot;manage=
ment unix-script&quot;, false);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            opt=
ions-&gt;management_addr =3D p[1];</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        }</span><br><span>         options-&gt;management_po=
rt =3D p[2];</span><br><span>         if (p[3])</span><br><span>         {<=
/span><br><span>diff --git a/src/openvpn/options=2Eh b/src/openvpn/options=
=2Eh</span><br><span>index 0112c5f=2E=2E0512535 100644</span><br><span>--- =
a/src/openvpn/options=2Eh</span><br><span>+++ b/src/openvpn/options=2Eh</sp=
an><br><span>@@ -450,6 +450,8 @@</span><br><span>     const char *managemen=
t_addr;</span><br><span>     const char *management_port;</span><br><span> =
    const char *management_user_pass;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /** Script executed to talk to the management interfa=
ce */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char=
 *management_script;</span><br><span>     int management_log_history_cache;=
</span><br><span>     int management_echo_buffer_size;</span><br><span>    =
 int management_state_buffer_size;</span><br></pre><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1852?usp=3Demail">change 18=
52</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1852?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I307e64079f436aa782f7e24bfff665a545ad2fa0 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1852 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 18 </div>
<div style=3D"display:none"> Gerrit-Owner: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@li=
chtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div=
>

</body></html>
--JBFJe8ld7lk=--


--===============5301640291168641075==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5301640291168641075==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5301640291168641075==--

