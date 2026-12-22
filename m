Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D6A606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Rq0L9oOg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h0fYUIXY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DZBk9nvO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LiI9aova
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=24AWZ9eTXCy1q9EcDJUDZgITM7MVv6MEjKw2hGjc/pk=; b=Rq0L9oOg8R7+gRc2qUIyK2Oji9
	NE3/vQHKZg2ICS2V6kDtIz0CdgN57Gm8fQBNX3uFSCGW8WjxGVOKxlK027Q8PesWUherPDMlnaBJ3
	OBXIFvutIaOmBK+dcHrHZL0/3tXN10s1OUUaz+t5NNB4gSI3dRrKeK879ueuOiRjZrt0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfnUE-000000003XS-3a0r;
	Tue, 22 Dec 2026 00:12:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfnUC-000000003XL-1IeX
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 00:12:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lbXbeB4kGkhvq/tABbRYW/l5ObvI49DEcBmf0sr9BX8=; b=h0fYUIXYDrkbr8C3ZajH263Qtq
 GxV283TWl0AbAt5NNPznCg6E/tix5o9+J4vtF7Lco+uTtw/m3s4pRW8Q9b3ccFCpEzJ92rU/4GG5P
 qhdYAkn4cYkkYFEoKsiXq2yYVYB+IPmhmQk6VQnDPADSXX3YwDyZGDz/UlXdOfmjk7A4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=lbXbeB4kGkhvq/tABbRYW/l5ObvI49DEcBmf0sr9BX8=; b=DZBk9nvOWj/sS8bRoTG8sMShpr
 rveHl7VYFZj3G8J/VvBfvwV+Xbi6jLfsISDqR/rUkUi03zokRP+GscCpZLDsKG4LFqqlw37iX9Yk/
 BIoGtM0WH41/zcGzvffn7qGndcYOOaKQ29+Q3rQD6u9uUno4HzYRX0fEpOQ9olpKsYWk=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfnUA-000000001dg-0HQi for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 00:12:12 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so2042905e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 16:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797898323; x=1798503123; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lbXbeB4kGkhvq/tABbRYW/l5ObvI49DEcBmf0sr9BX8=;
 b=LiI9aovaLuIAMtNO9GUR1wNx8arPGIeYH5MeI07jb0Y70X2zrbHZFvg7ewKvc956Cj
 j5Ugq4uG7uAZdl9AZXIZql6NKzVlQgAWwNU1fT/dYC30Ihrre3ltSsQLDTehcW7Sg6bz
 ezBlgXv5owka4BIfxZO+/+OQ6SyqmYSaSzs3deTMBYC6W0JPPYlbjwI7rAnngvrmzMt6
 oUDTsqEFjmdBLTj2syf9XnajjJNm42ddn9062LA0fp5OhgmBuAViEx2b58S3rDm4ufPv
 dEyTmDtcb8QcYM7QTc9l87rqGMipSThRzVSklFCYuO0WJiEqSFsSadoBqfIcT835mYt5
 bc2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797898323; x=1798503123;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lbXbeB4kGkhvq/tABbRYW/l5ObvI49DEcBmf0sr9BX8=;
 b=cx/YJqMyP//y45mdWhzrH3Ib0utA6VlQc63LUfDE8EL8IimrlD/NFQswg8EmGVOwBL
 67SuFi1Tk0kS1gX93NFx3MCcIoAXMygVkwqX4tqPw5og4MAl+3SsML93OXP1rypW9JvP
 wR+6lLRV3DBvlmV3OOR6oVfnvj2IGrny2b0s4m1jJssLfS5zlkvO6dlTyUb1kHqTPTcA
 crOGA1wgpCQsf7oLR4z3RknypZgdrR9HmOP/mvECfLN3RcP27R+Cnl0i3WCRiOEgDPfU
 KY+PvKZPwpaS7GDIT0vwpno0M7xX+HWP3QevLV1FRIGqG/I5jiykl/+kRugVRuzBGML+
 a73Q==
X-Gm-Message-State: AB4q+uEVZaq9p3RaWDOQZOjCU6DsxegfuJFWHizqhnd3n7rB1NQmd3VH
 /LtIk+d6aZFugUP0PEfWrmpuBJ0RgoRqo/6rmELgYmZDQVmFsxbAxaLbKoUB4urf8XOnVmhZpV+
 L0FyhCWuH+d7yRBbDTsav+JvK12XCnv1qkbcDZWBeVnFFq9AkwHtDh6rgpCBou+Kr4xm+lECVgX
 3ktiJOzQ==
X-Gm-Gg: AZFdTZcQAvBvq5pkGTuJ9rKYusEA8i5fyWixG58qrjwTSPjFNmPeUDpo1xNpuURp/t2
 s9VJ4ACSqiATlNpXluoU1Iz0S6y75+UC/GKpNkDkzj0+GUINCUUEyWaGm2OL4TM5JXcvAARfbdF
 QDSk1HCInpbLz+VZ40TvXqRIQknl1tofMOmveFxz1DxYCxSGx68gbkXpI1S/G4FkpVrq2uDjIcg
 t826OcrPOcGx2hR5JhO0ZUMRmKLFCH213TvnEPaU06bBd+oCXU5CJeK9Fq1pg8mocux8ktfo/pl
 AVLaiZc01WQzDkay/ImJGq2qxvAcueGwHTuSczCwaSAzrm3hmsZrCp3/cFKBI5V9UEzgNv1AD8l
 vdA1le5K+q6ODBwesXM3RnX7lW3sTkqB1KjTfNq78kxO5bgzUAwjz1G+tAEjQcURCbX50D7glv4
 26pJh9dkXYs5kSLD0/tnFltyKLnPz5BpyzlTXRkZJ3/Ep1iwzyOCpYdk/OoIdW6ZZ+x32TDIRn/
 Seva5PB0Mo/irhrs+6cZKKRoKpZzIlMC8gRxQeQRPnbq3bKhCjhsXrVgjrIBd8zCdS2xUZ5Qj9P
 GkdYUNRd24IL86Hs13P9XOjpk40ZhUWz8rFOcjG+hXiX5liUYR5BBmKM/QJM8DJDkMhZC+WAQsz
 ZySeZB1hgof4sFODbwwzyT6tvNJIYgqC2uADwtk0pA1raNzFq2jJQiqTDnxssrxXF/exPlnrNR3
 WCBKN/LnjzySrtfa/v4L8F0PCuic1uP+2PJmCyumA=
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id
 5b1f17b1804b1-4bdcf8e49ffmr5832405e9.30.1797898323298; 
 Mon, 21 Dec 2026 16:12:03 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm257672255e9.12.2026.12.21.16.12.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:12:02 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 00:12:02 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iee3331b4fb6ec56df694472292cc7531c68e9155
X-Gerrit-Change-Number: 2462
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2462?usp=email>
X-Gerrit-Commit: ed609aedc9aa27c14e921ff9a0420e43f297ed02
References: <gerrit.1797898321000.Iee3331b4fb6ec56df694472292cc7531c68e9155@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3ODk4MzIxMDAwLkllZTMzMzFiNGZiNmVjNTZkZjY5NDQ3MjI5MmNjNzUzMWM2OGU5MTU1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a6e1c05795e15a1083c49d9213541205fea4027d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfnUA-000000001dg-0HQi
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl_verify: reject
 the certificate if the CRL directory lookup fails
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8403293930080075664=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8403293930080075664==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4qOpQD1SeCE="; charset=UTF-8

--4qOpQD1SeCE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2462?usp=3Demail

to review the following change=2E
=


Change subject: ssl_verify: reject the certificate if the CRL directory l=
ookup fails
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

s=
sl_verify: reject the certificate if the CRL directory lookup fails

With "=
--crl-verify <dir> dir", verify_check_crl_dir() takes any failure
to open <=
dir>/<serial> as "not revoked"=2E If the --user may not read that
file or s=
earch the directory, OpenVPN accepts a revoked certificate
without logging =
the error=2E The access check at startup does not catch
this, as it runs be=
fore the privileges are dropped=2E

Only take ENOENT as "not revoked", whic=
h still includes a directory
that is removed after startup=2E For any other=
 error, log the reason and
reject the certificate=2E With a directory that =
the --user may not search,
this now rejects every certificate=2E

Add t_ser=
ver_null tests for a certificate listed in the directory and
for one whose =
entry can't be opened=2E The latter fails without the fix=2E

Change-Id: Ie=
e3331b4fb6ec56df694472292cc7531c68e9155
Signed-off-by: Nexory <St4yl3r30@ho=
tmail=2Ede>
---
M Changes=2Emd
M doc/man-sections/tls-options=2Erst
M src/o=
penvpn/ssl_verify=2Ec
M tests/t_server_null=2Esh
M tests/t_server_null_defa=
ult=2Erc
5 files changed, 44 insertions(+), 3 deletions(-)



  git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/62/2462/1

diff --git=
 a/Changes=2Emd b/Changes=2Emd
index a2f2a69=2E=2Ecbc3d58b 100644
--- a/Cha=
nges=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,14 @@
   command sources `dns_var=
s_file`, you can remove that, the variable is no
   longer set=2E
 
+* **`-=
-crl-verify <dir> dir` rejects certificates it cannot check**
+
+  Any fail=
ure to open the file named after the serial number used to count as
+  "not=
 revoked"=2E Now only a missing file does=2E Any other error is logged and =
the
+  certificate is rejected=2E If you use `--user`, make sure that this =
user can
+  search the directory and read the files in it=2E If it cannot s=
earch the
+  directory, all peers are rejected=2E
+
 ## Maintainer-visible =
changes
 
 - The configure-time option `--enable-debug` is no longer  avail=
able
diff --git a/doc/man-sections/tls-options=2Erst b/doc/man-sections/tls=
-options=2Erst
index 3aa710c=2E=2E96aaaf5 100644
--- a/doc/man-sections/tls=
-options=2Erst
+++ b/doc/man-sections/tls-options=2Erst
@@ -169,6 +169,11 @=
@
             ``--user``, make sure that this user has sufficient
        =
     privileges to read the file=2E
 
+            With :code:`dir`, a cert=
ificate is rejected if looking up the
+            file fails for any reaso=
n other than the file not existing=2E If
+            the directory itself =
is removed after startup, certificates are
+            treated as not revo=
ked=2E
+
 
 --dh file
   File containing finite field Diffie Hellman parame=
ters in =2Epem format (used
diff --git a/src/openvpn/ssl_verify=2Ec b/src/o=
penvpn/ssl_verify=2Ec
index 67f384c=2E=2Ef972892 100644
--- a/src/openvpn/s=
sl_verify=2Ec
+++ b/src/openvpn/ssl_verify=2Ec
@@ -587,6 +587,13 @@
       =
      serial);
         goto cleanup;
     }
+    if (errno !=3D ENOENT)
+ =
   {
+        /* can't tell whether the certificate is revoked, so reject i=
t */
+        msg(D_TLS_ERRORS | M_ERRNO, "VERIFY CRL: depth=3D%d, %s, cann=
ot open %s", cert_depth, subject,
+            fn);
+        goto cleanup;
=
+    }
 
     ret =3D SUCCESS;
 
diff --git a/tests/t_server_null=2Esh b/te=
sts/t_server_null=2Esh
index c633614=2E=2E72d8138 100755
--- a/tests/t_serv=
er_null=2Esh
+++ b/tests/t_server_null=2Esh
@@ -58,6 +58,14 @@
 # Create di=
rectory for server and client logs
 mkdir $t_server_null_logdir
 
+# Create=
 the directories for --crl-verify=2E 8 is the serial number of
+# client-re=
voked=2Ecrt in sample/sample-keys=2E gen-sample-keys=2Esh uses random
+# se=
rial numbers, so adapt the file names when the keys are regenerated=2E
+# A=
 symlink to itself exists, but not even root can open it=2E
+mkdir "${t_ser=
ver_null_logdir}/crl" "${t_server_null_logdir}/crl-error"
+touch "${t_serve=
r_null_logdir}/crl/8"
+ln -s 8 "${t_server_null_logdir}/crl-error/8"
+
 "${=
srcdir}/t_server_null_server=2Esh" &
 T_SERVER_NULL_SERVER_PID=3D$!
 
diff =
--git a/tests/t_server_null_default=2Erc b/tests/t_server_null_default=2Erc=

index c6540cb=2E=2Ed878f5b 100755
--- a/tests/t_server_null_default=2Erc
+=
++ b/tests/t_server_null_default=2Erc
@@ -56,7 +56,7 @@
 SERVER_SERVER_2=3D=
"--server 10=2E29=2E42=2E0 255=2E255=2E255=2E0"
 SERVER_MGMT_PORT_2=3D"1119=
5"
 SERVER_EXEC_2=3D"${SERVER_EXEC}"
-SERVER_CONF_2=3D"${SERVER_CONF_BASE} =
${SERVER_SERVER_2} --lport 1195 --proto tcp --management 127=2E0=2E0=2E1 ${=
SERVER_MGMT_PORT_2} --dh none"
+SERVER_CONF_2=3D"${SERVER_CONF_BASE} ${SERV=
ER_SERVER_2} --lport 1195 --proto tcp --management 127=2E0=2E0=2E1 ${SERVER=
_MGMT_PORT_2} --dh none --crl-verify ${t_server_null_logdir}/crl dir"
 
 SE=
RVER_NAME_3=3D"t_server_null_server-1196_udp"
 SERVER_SERVER_3=3D"--server =
10=2E29=2E43=2E0 255=2E255=2E255=2E0"
@@ -68,7 +68,7 @@
 SERVER_SERVER_4=3D=
"--server 10=2E29=2E44=2E0 255=2E255=2E255=2E0"
 SERVER_MGMT_PORT_4=3D"1119=
7"
 SERVER_EXEC_4=3D"${SERVER_EXEC}"
-SERVER_CONF_4=3D"${SERVER_CONF_BASE_M=
ULTISOCKET} ${SERVER_SERVER_4} --local 127=2E0=2E0=2E1 1197 tcp --local ::1=
 1197 udp --management 127=2E0=2E0=2E1 ${SERVER_MGMT_PORT_4}"
+SERVER_CONF_=
4=3D"${SERVER_CONF_BASE_MULTISOCKET} ${SERVER_SERVER_4} --local 127=2E0=2E0=
=2E1 1197 tcp --local ::1 1197 udp --management 127=2E0=2E0=2E1 ${SERVER_MG=
MT_PORT_4} --crl-verify ${t_server_null_logdir}/crl-error dir"
 
 # Test cl=
ient configurations
 CLIENT_EXEC=3D"${top_builddir}/src/openvpn/openvpn"
@@=
 -78,8 +78,9 @@
 
 CLIENT_CIPHER_OPTS=3D""
 CLIENT_CERT_OPTS=3D"--ca ${CA} =
--cert ${CLIENT_CERT} --key ${CLIENT_KEY} --tls-auth ${TA} 1"
+CLIENT_REVOK=
ED_OPTS=3D"--cert ${sample_keys}/client-revoked=2Ecrt --key ${sample_keys}/=
client-revoked=2Ekey"
 
-TEST_RUN_LIST=3D"1a 1b 1c 1L 2a 2L 3a 3b 4a 4b 4c"=

+TEST_RUN_LIST=3D"1a 1b 1c 1L 2a 2b 2L 3a 3b 4a 4b 4c 4d"
 CLIENT_CONF_BAS=
E=3D"${CLIENT_NULL_OPTS} ${CLIENT_BASE_OPTS} ${CLIENT_CIPHER_OPTS} ${CLIENT=
_CERT_OPTS}"
 CLIENT_CONF_BASE_LWIP=3D"${CLIENT_LWIP_OPTS} ${CLIENT_BASE_OP=
TS} ${CLIENT_CIPHER_OPTS} ${CLIENT_CERT_OPTS}"
 
@@ -110,6 +111,12 @@
 CLIE=
NT_EXEC_2a=3D"${CLIENT_EXEC}"
 CLIENT_CONF_2a=3D"${CLIENT_CONF_BASE} --remo=
te 127=2E0=2E0=2E1 1195 tcp --proto tcp"
 
+# client certificate is listed =
in the --crl-verify directory
+TEST_NAME_2b=3D"t_server_null_client=2Esh-op=
envpn_current_tcp_revoked_fail"
+SHOULD_PASS_2b=3D"no"
+CLIENT_EXEC_2b=3D"$=
{CLIENT_EXEC}"
+CLIENT_CONF_2b=3D"${CLIENT_CONF_BASE} ${CLIENT_REVOKED_OPTS=
} --remote 127=2E0=2E0=2E1 1195 tcp --proto tcp"
+
 TEST_NAME_2L=3D"t_serve=
r_null_client=2Esh-openvpn_current_tcp_lwip"
 SHOULD_PASS_2L=3D"yes"
 CLIEN=
T_EXEC_2L=3D"${CLIENT_EXEC}"
@@ -143,3 +150,9 @@
 SHOULD_PASS_4c=3D"no"
 CL=
IENT_EXEC_4c=3D"${CLIENT_EXEC}"
 CLIENT_CONF_4c=3D"${CLIENT_CONF_BASE} --re=
mote ::1 1197 tcp"
+
+# server can't open the --crl-verify directory entry =
of the client certificate
+TEST_NAME_4d=3D"t_server_null_client=2Esh-openvp=
n_current_multisocket_ipv4_tcp_crl_error_fail"
+SHOULD_PASS_4d=3D"no"
+CLIE=
NT_EXEC_4d=3D"${CLIENT_EXEC}"
+CLIENT_CONF_4d=3D"${CLIENT_CONF_BASE} ${CLIE=
NT_REVOKED_OPTS} --remote 127=2E0=2E0=2E1 1197 tcp"

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2462?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerri=
t-Branch: master
Gerrit-Change-Id: Iee3331b4fb6ec56df694472292cc7531c68e915=
5
Gerrit-Change-Number: 2462
Gerrit-PatchSet: 1
Gerrit-Owner: Nexory <Nexor=
yOSS@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--4qOpQD1SeCE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory would like Arne Schwab=
e to <strong>review</strong> this change=2E
</p><p><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2462?usp=3Demail">View Change</a></p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">ssl_verify: reject the certificate if the CRL directory lookup fails<=
br><br>With &quot;--crl-verify &lt;dir&gt; dir&quot;, verify_check_crl_dir(=
) takes any failure<br>to open &lt;dir&gt;/&lt;serial&gt; as &quot;not revo=
ked&quot;=2E If the --user may not read that<br>file or search the director=
y, OpenVPN accepts a revoked certificate<br>without logging the error=2E Th=
e access check at startup does not catch<br>this, as it runs before the pri=
vileges are dropped=2E<br><br>Only take ENOENT as &quot;not revoked&quot;, =
which still includes a directory<br>that is removed after startup=2E For an=
y other error, log the reason and<br>reject the certificate=2E With a direc=
tory that the --user may not search,<br>this now rejects every certificate=
=2E<br><br>Add t_server_null tests for a certificate listed in the director=
y and<br>for one whose entry can&#39;t be opened=2E The latter fails withou=
t the fix=2E<br><br>Change-Id: Iee3331b4fb6ec56df694472292cc7531c68e9155<br=
>Signed-off-by: Nexory &lt;St4yl3r30@hotmail=2Ede&gt;<br>---<br>M Changes=
=2Emd<br>M doc/man-sections/tls-options=2Erst<br>M src/openvpn/ssl_verify=
=2Ec<br>M tests/t_server_null=2Esh<br>M tests/t_server_null_default=2Erc<br=
>5 files changed, 44 insertions(+), 3 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/62/246=
2/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/Changes=2Emd b/Changes=2Emd</span><br><span>index =
a2f2a69=2E=2Ecbc3d58b 100644</span><br><span>--- a/Changes=2Emd</span><br><=
span>+++ b/Changes=2Emd</span><br><span>@@ -57,6 +57,14 @@</span><br><span>=
   command sources `dns_vars_file`, you can remove that, the variable is no=
</span><br><span>   longer set=2E</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+* **`--crl-verify &lt;dir&gt; dir` reject=
s certificates it cannot check**</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Any =
failure to open the file named after the serial number used to count as</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  &quot;not revoked&quo=
t;=2E Now only a missing file does=2E Any other error is logged and the</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+  certificate is reject=
ed=2E If you use `--user`, make sure that this user can</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  search the directory and read the fil=
es in it=2E If it cannot search the</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+  directory, all peers are rejected=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span> ## Maintainer-visible =
changes</span><br><span> </span><br><span> - The configure-time option `--e=
nable-debug` is no longer  available</span><br><span>diff --git a/doc/man-s=
ections/tls-options=2Erst b/doc/man-sections/tls-options=2Erst</span><br><s=
pan>index 3aa710c=2E=2E96aaaf5 100644</span><br><span>--- a/doc/man-section=
s/tls-options=2Erst</span><br><span>+++ b/doc/man-sections/tls-options=2Ers=
t</span><br><span>@@ -169,6 +169,11 @@</span><br><span>             ``--use=
r``, make sure that this user has sufficient</span><br><span>             p=
rivileges to read the file=2E</span><br><span> </span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            With :code:`dir`, a certificate is =
rejected if looking up the</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            file fails for any reason other than the file not existi=
ng=2E If</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 the directory itself is removed after startup, certificates are</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            treated as not rev=
oked=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><=
span> </span><br><span> --dh file</span><br><span>   File containing finite=
 field Diffie Hellman parameters in =2Epem format (used</span><br><span>dif=
f --git a/src/openvpn/ssl_verify=2Ec b/src/openvpn/ssl_verify=2Ec</span><br=
><span>index 67f384c=2E=2Ef972892 100644</span><br><span>--- a/src/openvpn/=
ssl_verify=2Ec</span><br><span>+++ b/src/openvpn/ssl_verify=2Ec</span><br><=
span>@@ -587,6 +587,13 @@</span><br><span>             serial);</span><br><=
span>         goto cleanup;</span><br><span>     }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    if (errno !=3D ENOENT)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        /* can&#39;t tell whether the certificate i=
s revoked, so reject it */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        msg(D_TLS_ERRORS | M_ERRNO, &quot;VERIFY CRL: depth=3D%d, %s=
, cannot open %s&quot;, cert_depth, subject,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+            fn);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        goto cleanup;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span>     ret =
=3D SUCCESS;</span><br><span> </span><br><span>diff --git a/tests/t_server_=
null=2Esh b/tests/t_server_null=2Esh</span><br><span>index c633614=2E=2E72d=
8138 100755</span><br><span>--- a/tests/t_server_null=2Esh</span><br><span>=
+++ b/tests/t_server_null=2Esh</span><br><span>@@ -58,6 +58,14 @@</span><br=
><span> # Create directory for server and client logs</span><br><span> mkdi=
r $t_server_null_logdir</span><br><span> </span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+# Create the directories for --crl-verify=2E 8 is the=
 serial number of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# =
client-revoked=2Ecrt in sample/sample-keys=2E gen-sample-keys=2Esh uses ran=
dom</span><br><span style=3D"color: hsl(120, 100%, 40%);">+# serial numbers=
, so adapt the file names when the keys are regenerated=2E</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+# A symlink to itself exists, but no=
t even root can open it=2E</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+mkdir &quot;${t_server_null_logdir}/crl&quot; &quot;${t_server_null_=
logdir}/crl-error&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+touch &quot;${t_server_null_logdir}/crl/8&quot;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ln -s 8 &quot;${t_server_null_logdir}/crl=
-error/8&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span> &quot;${srcdir}/t_server_null_server=2Esh&quot; &amp;</span><b=
r><span> T_SERVER_NULL_SERVER_PID=3D$!</span><br><span> </span><br><span>di=
ff --git a/tests/t_server_null_default=2Erc b/tests/t_server_null_default=
=2Erc</span><br><span>index c6540cb=2E=2Ed878f5b 100755</span><br><span>---=
 a/tests/t_server_null_default=2Erc</span><br><span>+++ b/tests/t_server_nu=
ll_default=2Erc</span><br><span>@@ -56,7 +56,7 @@</span><br><span> SERVER_S=
ERVER_2=3D&quot;--server 10=2E29=2E42=2E0 255=2E255=2E255=2E0&quot;</span><=
br><span> SERVER_MGMT_PORT_2=3D&quot;11195&quot;</span><br><span> SERVER_EX=
EC_2=3D&quot;${SERVER_EXEC}&quot;</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-SERVER_CONF_2=3D&quot;${SERVER_CONF_BASE} ${SERVER_SERVER_2} --=
lport 1195 --proto tcp --management 127=2E0=2E0=2E1 ${SERVER_MGMT_PORT_2} -=
-dh none&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+SERVE=
R_CONF_2=3D&quot;${SERVER_CONF_BASE} ${SERVER_SERVER_2} --lport 1195 --prot=
o tcp --management 127=2E0=2E0=2E1 ${SERVER_MGMT_PORT_2} --dh none --crl-ve=
rify ${t_server_null_logdir}/crl dir&quot;</span><br><span> </span><br><spa=
n> SERVER_NAME_3=3D&quot;t_server_null_server-1196_udp&quot;</span><br><spa=
n> SERVER_SERVER_3=3D&quot;--server 10=2E29=2E43=2E0 255=2E255=2E255=2E0&qu=
ot;</span><br><span>@@ -68,7 +68,7 @@</span><br><span> SERVER_SERVER_4=3D&q=
uot;--server 10=2E29=2E44=2E0 255=2E255=2E255=2E0&quot;</span><br><span> SE=
RVER_MGMT_PORT_4=3D&quot;11197&quot;</span><br><span> SERVER_EXEC_4=3D&quot=
;${SERVER_EXEC}&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
SERVER_CONF_4=3D&quot;${SERVER_CONF_BASE_MULTISOCKET} ${SERVER_SERVER_4} --=
local 127=2E0=2E0=2E1 1197 tcp --local ::1 1197 udp --management 127=2E0=2E=
0=2E1 ${SERVER_MGMT_PORT_4}&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+SERVER_CONF_4=3D&quot;${SERVER_CONF_BASE_MULTISOCKET} ${SERVE=
R_SERVER_4} --local 127=2E0=2E0=2E1 1197 tcp --local ::1 1197 udp --managem=
ent 127=2E0=2E0=2E1 ${SERVER_MGMT_PORT_4} --crl-verify ${t_server_null_logd=
ir}/crl-error dir&quot;</span><br><span> </span><br><span> # Test client co=
nfigurations</span><br><span> CLIENT_EXEC=3D&quot;${top_builddir}/src/openv=
pn/openvpn&quot;</span><br><span>@@ -78,8 +78,9 @@</span><br><span> </span>=
<br><span> CLIENT_CIPHER_OPTS=3D&quot;&quot;</span><br><span> CLIENT_CERT_O=
PTS=3D&quot;--ca ${CA} --cert ${CLIENT_CERT} --key ${CLIENT_KEY} --tls-auth=
 ${TA} 1&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+CLIEN=
T_REVOKED_OPTS=3D&quot;--cert ${sample_keys}/client-revoked=2Ecrt --key ${s=
ample_keys}/client-revoked=2Ekey&quot;</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-TEST_RUN_LIST=3D&quot;1a 1b 1c 1L 2a 2L =
3a 3b 4a 4b 4c&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+TEST_RUN_LIST=3D&quot;1a 1b 1c 1L 2a 2b 2L 3a 3b 4a 4b 4c 4d&quot;</span><=
br><span> CLIENT_CONF_BASE=3D&quot;${CLIENT_NULL_OPTS} ${CLIENT_BASE_OPTS} =
${CLIENT_CIPHER_OPTS} ${CLIENT_CERT_OPTS}&quot;</span><br><span> CLIENT_CON=
F_BASE_LWIP=3D&quot;${CLIENT_LWIP_OPTS} ${CLIENT_BASE_OPTS} ${CLIENT_CIPHER=
_OPTS} ${CLIENT_CERT_OPTS}&quot;</span><br><span> </span><br><span>@@ -110,=
6 +111,12 @@</span><br><span> CLIENT_EXEC_2a=3D&quot;${CLIENT_EXEC}&quot;</=
span><br><span> CLIENT_CONF_2a=3D&quot;${CLIENT_CONF_BASE} --remote 127=2E0=
=2E0=2E1 1195 tcp --proto tcp&quot;</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+# client certificate is listed in the --c=
rl-verify directory</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
TEST_NAME_2b=3D&quot;t_server_null_client=2Esh-openvpn_current_tcp_revoked_=
fail&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+SHOULD_PA=
SS_2b=3D&quot;no&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+CLIENT_EXEC_2b=3D&quot;${CLIENT_EXEC}&quot;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+CLIENT_CONF_2b=3D&quot;${CLIENT_CONF_BASE} ${CLI=
ENT_REVOKED_OPTS} --remote 127=2E0=2E0=2E1 1195 tcp --proto tcp&quot;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> TEST_NA=
ME_2L=3D&quot;t_server_null_client=2Esh-openvpn_current_tcp_lwip&quot;</spa=
n><br><span> SHOULD_PASS_2L=3D&quot;yes&quot;</span><br><span> CLIENT_EXEC_=
2L=3D&quot;${CLIENT_EXEC}&quot;</span><br><span>@@ -143,3 +150,9 @@</span><=
br><span> SHOULD_PASS_4c=3D&quot;no&quot;</span><br><span> CLIENT_EXEC_4c=
=3D&quot;${CLIENT_EXEC}&quot;</span><br><span> CLIENT_CONF_4c=3D&quot;${CLI=
ENT_CONF_BASE} --remote ::1 1197 tcp&quot;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+# server can&#39;t open the --crl-verify directory entry of the client =
certificate</span><br><span style=3D"color: hsl(120, 100%, 40%);">+TEST_NAM=
E_4d=3D&quot;t_server_null_client=2Esh-openvpn_current_multisocket_ipv4_tcp=
_crl_error_fail&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+SHOULD_PASS_4d=3D&quot;no&quot;</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+CLIENT_EXEC_4d=3D&quot;${CLIENT_EXEC}&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+CLIENT_CONF_4d=3D&quot;${CLIENT_CONF_=
BASE} ${CLIENT_REVOKED_OPTS} --remote 127=2E0=2E0=2E1 1197 tcp&quot;</span>=
<br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2462?usp=3Demail">change 2462</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2462?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: Iee3331b4fb6ec56df694472292cc7531c68e=
9155 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2462 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Nexory &lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>

</body></html>
--4qOpQD1SeCE=--


--===============8403293930080075664==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8403293930080075664==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8403293930080075664==--

