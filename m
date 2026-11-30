Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F40606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lyMBfm7h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gdDpUQH8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=c3yLEDpq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=C2NA/a6Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=q4Ntm7FBRRORXWEvHqO9DhuA97Wy44lElUrfBn2RX7w=; b=lyMBfm7hNt706mrY2CU86DPcao
	/wNAYLy2wU2zzLKfhVQrC6HanlrFLkKK0yqkSjuxGcoWJpQjV0FV4lH3DPJ/v4UtED345uuw8M+hy
	JvcmUdE+uVrW7d55/9264VR8YyMp4urj/rtNIDPwDVI1mF9/oxEhibFeD0a4rLbd0tBY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY0Il-000000001Oa-2bk6;
	Mon, 30 Nov 2026 12:16:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY0Ik-000000001OP-2LEI
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 12:16:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bb/r8nqHIy9G4Ehv2TyQKsNMnGbZgnTWJp/oY9O0huA=; b=gdDpUQH8X9jDjHHybLoLdBTZnB
 PiVJKQPidbaW5osvblpv0rZ1pk3lazKtsuzQJatJy4j858d0HZpGjUywOHLk3IHvmXtNJ7HKZfZFi
 acEpbw6a6osufU+H2ycBW4oSPdr83b2/l4m3Y2W5PI6QsG5JQ0mnhtzgCj0lqqwoj870=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bb/r8nqHIy9G4Ehv2TyQKsNMnGbZgnTWJp/oY9O0huA=; b=c3yLEDpqM08A0YhK6mTXTrwgI4
 N1QDRa4bgkWI+FR8oU1dbNXGxV812L8XQj0xpN/59TSoUh/mWfQgWtaAerj5YSmBeUXHXcJ7Q9RJg
 AyPyoMLKRJwggyzWZIuVHRbCGbs7eYz/SELllvGa3IcI+EVnVmziwX32yC34lKj8LzsY=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY0Ih-000000004sg-3Lfo for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 12:16:10 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so7494078f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 04:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796040961; x=1796645761; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bb/r8nqHIy9G4Ehv2TyQKsNMnGbZgnTWJp/oY9O0huA=;
 b=C2NA/a6Q3yMVITk5bn28eZ3cKO3aY40wP0am4xloV28ppB5+LVJu7yHpikaWuzCYnY
 iM61xe+8oG+stHfFlytO+p3SBCA5I9jcYL+nL4NnZJBnCA5GtxKVl7z9t/zofZqq8w9c
 Nhr1oTgaCJtXIOiWlRCwVcRz33iLdR+a6McGyJv8xa9AFhg92YbH733+v19x+lush7pn
 wBee0mZbnV1//rH67I9JEKN+UT0vBY5eD1wynBeEt1ZOM4mbeNf8ENhulGy23WIOTI/5
 xjUP2oq08bhrkXellsqYOcavKq7COmkqlYsWiAgRjhIOeqKsl5o4ZKs0ZHJD57ZWE6LJ
 M3bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796040961; x=1796645761;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bb/r8nqHIy9G4Ehv2TyQKsNMnGbZgnTWJp/oY9O0huA=;
 b=DU5dh+0fZN/Q0nmUdu7JE6w6H5+q6wtbGzNzCTytGZRnDNaGFy6wds8+qnW6PDAC0r
 vI0z79Z/nv8ikgk85Hnu5xhR+R9RBzwun9LNqbgH9vmysZpzh4k9MkDsgXw29st/Mk+p
 0vR3AYQc055I201+jkXj3dIAm4CTzh5Dma4y9ZUkIsEouz4TfnZgjAxAiKy3EyIlYrFm
 yogya7Ig4KtOoZXdP6xmaJPg0hOSLICXu2Pt3P7v1u466iOovw22GILkI7Pl5ZH+MRaf
 exiIXXFNpX9UoZGwOg+tRLpYUy4rq/JWHCdaiSGyywAOMp2DlbJ5nsAVRq2gZAjhfFFb
 uCuA==
X-Gm-Message-State: APuU4Z9dAXYk6tiM64dF8nQ1JI+OlQZEk7983BK1idwuIhlZwpJk3h2P
 2uu1x3v44Hm2zanOtJtVt3U4rTQx43Q1Cs77BH8Qd+fJ+OultcCFTSoGDxutTQ3Mx6dP7zbpg3a
 TVy9Ka1E9Wag49nufOXZqCFILAiTFINNh7yLbqrG3cenll52fW906a9cnBMwdeZuNO0Q/WnxyDV
 ptZ+8iTg==
X-Gm-Gg: AZFdTZczED8m5rVCb2Hsi+VtJ93JJ8exPwOwD/CH1maZCsvAFhexyG9dZRehlT5Y2u/
 Z6T7vtpQKQlv6QddnHz2xH0Pqa3t2JDPLZ5EYz8rrHPEyhFOUQZaV5lqGhKXa0LWLv6n+R04/yp
 vIR8ouyotXZHpybV2+HmMt7zYuUHwhHNcZLeA8xcOVoV0lM2MXIkVCk4sKQQTGv5yJSkeqRnvJd
 /SCGJLtdnz9+4Iojeg3XK5g50k/5d0c892LBSuzUlOGCmLRol6bQSTwYBonBYJn9VJ/Rc79P9Ct
 ciLMsHv/g/zbW4tfv+iWdcIO1vcOk62YBK+HJqERgF7AQjR+KfrCnqhtF/L8tnQ1ueK8FqgpC0z
 B8hMfFbkwPEFPtLUE16IbJDlyw2NgznCq5bYd28SFShIolymesmLzCfdY9anzzbJ/i8c+H2rc3a
 vlVT2GrDnCm+ZzOlyuGzff2f2YaqiI5Ij54plT5SDiz642BQnGB++vx4XxNEjr59Y1HEke+P1m9
 6+DSxr5Kdy4F85shh4e36tjuAHkgIfinNl65ih+ebLBF2zPaHLqFLX7MZDUDIfvckvLNbe9Oj1W
 miYgctOFXbo2QjqXN6zUpH9noOOZjZtoEgfK/43LEx3703kVjtU6BWha5olh4/JPwzkYA9Q6k4Y
 JTyNNWBUAfyAuDwQGiTvNFJFurHZy9fufB1KRjVpgOPggg67JfV7orXGil3r7P1tOMyjbQgFGUB
 0vvPOA98Df3X5x6JM3
X-Received: by 2002:a05:6000:1a8b:b0:48d:ed0a:e064 with SMTP id
 ffacd0b85a97d-4abb27274dcmr63646059f8f.24.1796040960836; 
 Mon, 30 Nov 2026 04:16:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c50sm63296142f8f.37.2026.11.30.04.16.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 04:16:00 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 12:16:00 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I8d2e7c12de329acc940facdcc95efe4682249f9c
X-Gerrit-Change-Number: 2375
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2375?usp=email>
X-Gerrit-Commit: 0da435b839c61686b6acb589191283e01c8ff118
References: <gerrit.1796040958000.I8d2e7c12de329acc940facdcc95efe4682249f9c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQwOTU4MDAwLkk4ZDJlN2MxMmRlMzI5YWNjOTQwZmFjZGNjOTVlZmU0NjgyMjQ5ZjljQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <785a67b5f4df3904e2d2c3a2b69ed6ea271a2bd0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY0Ih-000000004sg-3Lfo
Subject: [Openvpn-devel] [S] Change in openvpn[master]: auth-pam: don't
 truncate long usernames and passwords
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8205585306244708002=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8205585306244708002==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ERu9wvPmB8E="; charset=UTF-8

--ERu9wvPmB8E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2375?usp=3Demail

to review the following change=2E
=


Change subject: auth-pam: don't truncate long usernames and passwords
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

auth-pam: don't =
truncate long usernames and passwords

The background process read username=
, password and the static
challenge response into 128 byte buffers and sile=
ntly cut longer
values=2E Long passwords failed, and for passwords of 127 c=
haracters or
more, any password with the same first 127 characters was acce=
pted=2E

Size the buffers like USER_PASS_LEN in openvpn, and reject the
aut=
hentication if a received string still does not fit=2E

Change-Id: I8d2e7c1=
2de329acc940facdcc95efe4682249f9c
Signed-off-by: Razvan Cojocaru <razvanc@m=
ailbox=2Eorg>
---
M src/plugins/auth-pam/auth-pam=2Ec
1 file changed, 34 in=
sertions(+), 12 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/75/2375/1

diff --git a/src/plugins/auth-pam/auth-p=
am=2Ec b/src/plugins/auth-pam/auth-pam=2Ec
index 16fd2a1=2E=2E821dae1 10064=
4
--- a/src/plugins/auth-pam/auth-pam=2Ec
+++ b/src/plugins/auth-pam/auth-p=
am=2Ec
@@ -48,6 +48,7 @@
 #include <signal=2Eh>
 #include <syslog=2Eh>
 #in=
clude <limits=2Eh>
+#include <stdbool=2Eh>
 #include "utils=2Eh"
 #include =
<arpa/inet=2Eh>
 #include <openvpn-plugin=2Eh>
@@ -100,6 +101,9 @@
 
 #defi=
ne N_NAME_VALUE 16
 
+/* max=2E length of username/password in openvpn, inc=
luding the NUL */
+#define USER_PASS_LEN 4096
+
 struct name_value
 {
     =
const char *name;
@@ -120,10 +124,10 @@
 {
     int verb;
 
-    char usern=
ame[128];
-    char password[128];
+    char username[USER_PASS_LEN];
+    =
char password[USER_PASS_LEN];
     char common_name[128];
-    char respons=
e[128];
+    char response[USER_PASS_LEN];
     char remote[INET6_ADDRSTRLE=
N];
 
     const struct name_value_list *name_value_list;
@@ -169,16 +173,2=
4 @@
     }
 }
 
+/*
+ * Receive a string sent by send_string()=2E *truncat=
ed is set if it did not
+ * fit into buffer=2E It is cut off and terminated=
 in that case=2E
+ */
 static ssize_t
-recv_string(int fd, char *buffer, si=
ze_t len)
+recv_string(int fd, char *buffer, size_t len, bool *truncated)
 =
{
     if (len > 0)
     {
         memset(buffer, 0, len);
         ssize_=
t size =3D read(fd, buffer, len);
-        buffer[len - 1] =3D 0;
         =
if (size >=3D 1)
         {
+            if (buffer[size - 1] !=3D '\0')
+ =
           {
+                buffer[len - 1] =3D '\0';
+                *t=
runcated =3D true;
+            }
             return size;
         }
    =
 }
@@ -993,11 +1005,13 @@
         switch (command)
         {
            =
 case COMMAND_VERIFY:
-                if (recv_string(fd, up=2Eusername, s=
izeof(up=2Eusername)) =3D=3D -1
-                    || recv_string(fd, up=
=2Epassword, sizeof(up=2Epassword)) =3D=3D -1
-                    || recv_=
string(fd, up=2Ecommon_name, sizeof(up=2Ecommon_name)) =3D=3D -1
-         =
           || recv_string(fd, ac_file_name, sizeof(ac_file_name)) =3D=3D -1=

-                    || recv_string(fd, up=2Eremote, sizeof(up=2Eremote)) =
=3D=3D -1)
+            {
+                bool truncated =3D false;
+     =
           if (recv_string(fd, up=2Eusername, sizeof(up=2Eusername), &trunc=
ated) =3D=3D -1
+                    || recv_string(fd, up=2Epassword, size=
of(up=2Epassword), &truncated) =3D=3D -1
+                    || recv_strin=
g(fd, up=2Ecommon_name, sizeof(up=2Ecommon_name), &truncated) =3D=3D -1
+  =
                  || recv_string(fd, ac_file_name, sizeof(ac_file_name), &t=
runcated) =3D=3D -1
+                    || recv_string(fd, up=2Eremote, si=
zeof(up=2Eremote), &truncated) =3D=3D -1)
                 {
              =
       plugin_log(PLOG_ERR | PLOG_ERRNO, MODULE,
                          =
      "BACKGROUND: read error on command channel: code=3D%d, exiting",
@@ -=
1016,12 +1030,19 @@
 #endif
                 }
 
+                if (trunc=
ated)
+                {
+                    plugin_log(PLOG_ERR, MODULE,
=
+                               "BACKGROUND: user '%s': auth data too long,=
 rejecting",
+                               up=2Eusername);
+             =
   }
+
                 /* If password is of the form SCRV1:base64:base64 s=
plit it up */
                 split_scrv1_password(&up);
 
               =
  /* client wants deferred auth
                  */
-                if (s=
trlen(ac_file_name) > 0)
+                if (!truncated && strlen(ac_file_=
name) > 0)
                 {
                     do_deferred_pam_auth(fd,=
 ac_file_name, service, &up);
                     break;
@@ -1031,7 +1052,=
7 @@
                 /* non-deferred auth: wait for pam result and send
  =
                * result back via control socketpair
                  */
-=
                if (pam_auth(service, &up)) /* Succeeded */
+              =
  if (!truncated && pam_auth(service, &up)) /* Succeeded */
               =
  {
                     if (send_control(fd, RESPONSE_VERIFY_SUCCEEDED) =
=3D=3D -1)
                     {
@@ -1051,6 +1072,7 @@
                 }
=
                 plugin_secure_memzero(up=2Epassword, sizeof(up=2Epassword)=
);
                 break;
+            }
 
             case COMMAND_EXIT:=

                 goto done;

-- 
To view, visit https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2375?usp=3Demail
To unsubscribe, or for help writing mai=
l filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerri=
t-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerr=
it-Change-Id: I8d2e7c12de329acc940facdcc95efe4682249f9c
Gerrit-Change-Numbe=
r: 2375
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attent=
ion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--ERu9wvPmB8E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2375?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">auth-pam: don&#39;t truncate long usernames and passwor=
ds<br><br>The background process read username, password and the static<br>=
challenge response into 128 byte buffers and silently cut longer<br>values=
=2E Long passwords failed, and for passwords of 127 characters or<br>more, =
any password with the same first 127 characters was accepted=2E<br><br>Size=
 the buffers like USER_PASS_LEN in openvpn, and reject the<br>authenticatio=
n if a received string still does not fit=2E<br><br>Change-Id: I8d2e7c12de3=
29acc940facdcc95efe4682249f9c<br>Signed-off-by: Razvan Cojocaru &lt;razvanc=
@mailbox=2Eorg&gt;<br>---<br>M src/plugins/auth-pam/auth-pam=2Ec<br>1 file =
changed, 34 insertions(+), 12 deletions(-)<br><br></pre><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/75/2375/1</pre>=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/src/plugins/auth-pam/auth-pam=2Ec b/src/plugins/auth-pam/au=
th-pam=2Ec</span><br><span>index 16fd2a1=2E=2E821dae1 100644</span><br><spa=
n>--- a/src/plugins/auth-pam/auth-pam=2Ec</span><br><span>+++ b/src/plugins=
/auth-pam/auth-pam=2Ec</span><br><span>@@ -48,6 +48,7 @@</span><br><span> #=
include &lt;signal=2Eh&gt;</span><br><span> #include &lt;syslog=2Eh&gt;</sp=
an><br><span> #include &lt;limits=2Eh&gt;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+#include &lt;stdbool=2Eh&gt;</span><br><span> #includ=
e &quot;utils=2Eh&quot;</span><br><span> #include &lt;arpa/inet=2Eh&gt;</sp=
an><br><span> #include &lt;openvpn-plugin=2Eh&gt;</span><br><span>@@ -100,6=
 +101,9 @@</span><br><span> </span><br><span> #define N_NAME_VALUE 16</span=
><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* max=
=2E length of username/password in openvpn, including the NUL */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#define USER_PASS_LEN 4096</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struc=
t name_value</span><br><span> {</span><br><span>     const char *name;</spa=
n><br><span>@@ -120,10 +124,10 @@</span><br><span> {</span><br><span>     i=
nt verb;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-    char username[128];</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    char password[128];</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    char username[USER_PASS_LEN];</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    char password[USER_PASS_LEN];</span><br><span>=
     char common_name[128];</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-    char response[128];</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    char response[USER_PASS_LEN];</span><br><span>     char remot=
e[INET6_ADDRSTRLEN];</span><br><span> </span><br><span>     const struct na=
me_value_list *name_value_list;</span><br><span>@@ -169,16 +173,24 @@</span=
><br><span>     }</span><br><span> }</span><br><span> </span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ * Receive a string sent by send_string()=2E *truncated i=
s set if it did not</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * fit into buffer=2E It is cut off and terminated in that case=2E</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span> static =
ssize_t</span><br><span style=3D"color: hsl(0, 100%, 40%);">-recv_string(in=
t fd, char *buffer, size_t len)</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+recv_string(int fd, char *buffer, size_t len, bool *truncated)<=
/span><br><span> {</span><br><span>     if (len &gt; 0)</span><br><span>   =
  {</span><br><span>         memset(buffer, 0, len);</span><br><span>      =
   ssize_t size =3D read(fd, buffer, len);</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-        buffer[len - 1] =3D 0;</span><br><span>       =
  if (size &gt;=3D 1)</span><br><span>         {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+            if (buffer[size - 1] !=3D &#39;\0&=
#39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                buff=
er[len - 1] =3D &#39;\0&#39;;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                *truncated =3D true;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            }</span><br><span>             retur=
n size;</span><br><span>         }</span><br><span>     }</span><br><span>@=
@ -993,11 +1005,13 @@</span><br><span>         switch (command)</span><br><=
span>         {</span><br><span>             case COMMAND_VERIFY:</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-                if (recv_string=
(fd, up=2Eusername, sizeof(up=2Eusername)) =3D=3D -1</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    || recv_string(fd, up=
=2Epassword, sizeof(up=2Epassword)) =3D=3D -1</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                    || recv_string(fd, up=2Ecommon_=
name, sizeof(up=2Ecommon_name)) =3D=3D -1</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                    || recv_string(fd, ac_file_name, si=
zeof(ac_file_name)) =3D=3D -1</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                    || recv_string(fd, up=2Eremote, sizeof(up=2Erem=
ote)) =3D=3D -1)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       bool truncated =3D false;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                if (recv_string(fd, up=2Eusername, sizeof(up=
=2Eusername), &amp;truncated) =3D=3D -1</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+                    || recv_string(fd, up=2Epassword, s=
izeof(up=2Epassword), &amp;truncated) =3D=3D -1</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                    || recv_string(fd, up=2Ecom=
mon_name, sizeof(up=2Ecommon_name), &amp;truncated) =3D=3D -1</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                    || recv_strin=
g(fd, ac_file_name, sizeof(ac_file_name), &amp;truncated) =3D=3D -1</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                    || recv=
_string(fd, up=2Eremote, sizeof(up=2Eremote), &amp;truncated) =3D=3D -1)</s=
pan><br><span>                 {</span><br><span>                     plugi=
n_log(PLOG_ERR | PLOG_ERRNO, MODULE,</span><br><span>                      =
          &quot;BACKGROUND: read error on command channel: code=3D%d, exiti=
ng&quot;,</span><br><span>@@ -1016,12 +1030,19 @@</span><br><span> #endif</=
span><br><span>                 }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                if (truncated)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                    plugin_log(P=
LOG_ERR, MODULE,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                            &quot;BACKGROUND: user &#39;%s&#39;: auth data =
too long, rejecting&quot;,</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+                               up=2Eusername);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span>                 /* If p=
assword is of the form SCRV1:base64:base64 split it up */</span><br><span> =
                split_scrv1_password(&amp;up);</span><br><span> </span><br>=
<span>                 /* client wants deferred auth</span><br><span>      =
            */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
         if (strlen(ac_file_name) &gt; 0)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                if (!truncated &amp;&amp; strlen(ac_f=
ile_name) &gt; 0)</span><br><span>                 {</span><br><span>      =
               do_deferred_pam_auth(fd, ac_file_name, service, &amp;up);</s=
pan><br><span>                     break;</span><br><span>@@ -1031,7 +1052,=
7 @@</span><br><span>                 /* non-deferred auth: wait for pam re=
sult and send</span><br><span>                  * result back via control s=
ocketpair</span><br><span>                  */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                if (pam_auth(service, &amp;up)) /*=
 Succeeded */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          if (!truncated &amp;&amp; pam_auth(service, &amp;up)) /* Succeede=
d */</span><br><span>                 {</span><br><span>                   =
  if (send_control(fd, RESPONSE_VERIFY_SUCCEEDED) =3D=3D -1)</span><br><spa=
n>                     {</span><br><span>@@ -1051,6 +1072,7 @@</span><br><s=
pan>                 }</span><br><span>                 plugin_secure_memze=
ro(up=2Epassword, sizeof(up=2Epassword));</span><br><span>                 =
break;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }=
</span><br><span> </span><br><span>             case COMMAND_EXIT:</span><b=
r><span>                 goto done;</span><br></pre><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2375?usp=3Demail">change 2=
375</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2375?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I8d2e7c12de329acc940facdcc95efe4682249f9c </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2375 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--ERu9wvPmB8E=--


--===============8205585306244708002==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8205585306244708002==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8205585306244708002==--

