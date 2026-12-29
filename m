Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EF0606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NsYU3Kd3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XS6oNc6V;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hf/E7iPd;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gg0g3RGz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5F6UTmnySKqMQtil/McgFCl7uAVLrJD2n38WQvHoIZE=; b=NsYU3Kd3dJL7uXNsrOW5DyTYcx
	GupX6AEhS121eCmLhWYtnJuCIC3MuAZMDtMJksoIuzsTjae67qSo/jY0mTgQiTkyQkpke3vTnpb7d
	iN5KKVRIutXJNFY/2cvsGMTz0yuDuqup9yN3jOAYJtebMu/lc2JLWIGoLhh3hHmt2epk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiXJK-000000003Df-3q3m;
	Tue, 29 Dec 2026 13:32:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiXJH-000000003DW-0oSQ
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 13:32:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IkACRI481hhoLJHzxv8E222iFmdI2hMGXZxkeJJw+Zg=; b=XS6oNc6VF2AXP03+1N+0j4Z0Wk
 4XYOUx+KvcDPSRdzsGLTlsI47iVmlyPSScB4Q6wpfPHXCxMHDc4YOG0Q/qrydFeZ3k3ctPs1wGt6M
 nlAkkwt+2VUcKsg54+Hi80ROXDNTKRwLIeOqt6IYdnvZRDJiD3lD1l4V42JI763UcuHw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IkACRI481hhoLJHzxv8E222iFmdI2hMGXZxkeJJw+Zg=; b=hf/E7iPdCG+ASaHojWj8sxJ2n1
 jIEw079qPDMgYwbXKfgd2iBDUrrGkFuMYMtsuTKxNNdVX/06maUPYSSo54OsHmHYQemFwxR0tiYD/
 cLuQ5lH6q1tLraaw5IU79k/WpmXGDbqIUco6NOKFNW8X8sHbJnmYTPpwPdi/QO0d71dY=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiXJE-000000002oV-29Ch for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 13:32:15 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bf34cbec06so13072985e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 05:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798551126; x=1799155926; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IkACRI481hhoLJHzxv8E222iFmdI2hMGXZxkeJJw+Zg=;
 b=gg0g3RGzi/vZa5Y1j7llMD7g5VRjflVnrQ86XgbcVy1an73lfIfW5Lx7ZyfkHKrhxB
 /wDEDcBNw7Jhcv88jDganAOEhjtc6phrxazmDBe2tnHtRz4C6AlsK0nTHrE85shEAB/j
 /3hDAm3lEk4nSh3cdORFgM9T/le2UA+u7IBA0KSSDHwyRbmsVgoaV9uYjs5Vc2aIuJX8
 V4ZjqjTU043k8y9odXw4c+9o1q26H+Jp7QBU7Ut2TTDR8GOpZ/iaRRQINC8OBgfnqnf/
 dAvV0O1+yDCJwBopK2375UllTwO92x19FG+GIu+hoh+GMYfodG/kCl+1A21FuK53R8dv
 Ya9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798551126; x=1799155926;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=IkACRI481hhoLJHzxv8E222iFmdI2hMGXZxkeJJw+Zg=;
 b=cp38Ldj4EklEYxAUW5I3TT61bopmbETTRoBuVooa5+UMjQObhLcb56DQeEfc3RV/hB
 0KRanOjmyhpAkw62TShJmWBeq0B++TKL+leYDlMObh4aV1L0uWkBcAIqdx7f/1Tlrrz/
 LPSY6Z5MS3sWEukllvlrMGr8ufAPgwOe6iK5wW8vbSKPq3asOxU9AmYdG1OwXkc7r3N4
 I90Z5GVgEIpY4BefR7sKkLITd0IzNR7Jnj3p5jSoj1yyoq9Kkti70IP58MZDET+WPUph
 mmCRT5/TPr1lwTOKoaFQAUQU/aOr1inwQw/60vJviSUvRTqRKiOpQNFjZTMYwxZzqvnM
 AwOg==
X-Gm-Message-State: AB4q+uFtprQaa01Te+LAKe/DiDyo1vRG8hH5MTbAh7/fm0M62UKgdDWA
 N1ruKmKKzCf/ssZasIX4rAGIZHSd1Rr8X0IX4ipwNnHHzflz+29CNq4Sx0dF7IsbieqLaJ20kdN
 wePNtRYknU9TtEJcnjIfBNtAYbG0VbLyOYCIC95Fk0ER4+AuUCAVtd1+FRyEGDJDOdX41
X-Gm-Gg: AZFdTZdcZhf8Rvv4FTQJmBuJ6L4TT2o+tGJ3weZ33HkpOKdQsCQfRVhsYoM3th1jlfQ
 sg0v+ohfAbj6jq8WVpHT7FNrH5w1DajA83PxeQy1Of3ran78VsIBBpcbeTfZioWvv52QMSK+UuZ
 zp/BUJOW6tCIBMDrneN5F83EC0RZga95fUMtTV7rTga+SU5Fdd2wYrCJIcfaOjANdlbWX4XypMh
 /sRGsZnM+yxTunv+i25C4viS9k+Hz6IEjoahDMnGX2WO7cp7d38ne/WCYfY2EItO+nuJOHjTMDx
 +1JO/vwJlBJoj4H4sskHE/+m9UmhkCNDSMkZcEW+3PLKMg4X7y6dR4VdNgtJPq5qmD4lBKVy/BS
 sp+Msc7IQFPnqjWcNa27xqomydxNaryaqH+LpBxVJfiD+2ZVFbcN/b06Wv5pJxeIhIfOz6V1UfL
 nUEa0e1W0NyaB9dXTP7kgtKWWSmfS+19MWetbly0QUgizQZ/b/P+QmynQR7UzzaFzu5C4P0cCpC
 APQYwLrea4lXTZy4mFpzOnMb1JUg11AItjA5kotWi/Sz96JJrxEFcRI3dZ5/zcTU28Zda4u9mXq
 l+mCARx6Qh5933Wm7qsL+O5bBJvteiNo/0dkOWvolCcHg3ow/+gRCfgfTd7rDtkItb9b0fWSxax
 UeIrJvazJ6e7KsNjP2QttxIUiA+9z3ecgcrrhp9E8qWrwnuSLSLOLittPAsGl4Gcuz/Gc5JM+Kd
 4uezMd8I5FGYLQWNV79EsQA6vjPmkLMjLNtdK8uA==
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id
 5b1f17b1804b1-4bdd110009emr378256785e9.31.1798551125676; 
 Tue, 29 Dec 2026 05:32:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm782064755e9.9.2026.12.29.05.32.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 05:32:05 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 13:32:04 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: af1049ea4f2e6e55bd2602929aaf99b4f2e8777e
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b4e8e53786e674aafd3154c01e7c6583310a7390-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiXJE-000000002oV-29Ch
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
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
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2244882941893917160=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2244882941893917160==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pre47ql9iXI="; charset=UTF-8

--pre47ql9iXI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Hansaem W=
i=2E

Hello Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru, 

I'd like yo=
u to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2448?usp=3Demail

to look at the new patch set (#6)=2E

The fo=
llowing approvals got outdated and were removed:
Build-Request+1 by Gert Do=
ering

The change is no longer submittable: checks~ChecksSubmitRule is unsa=
tisfied now=2E


Change subject: Keep credential, key and config file conte=
nts out of stdio buffers
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E

Keep credential, key and config file contents out of stdio bu=
ffers

fclose() frees the stdio buffer without clearing it, so whatever was=
 read
through it stays in freed memory: the password from an --auth-user-pa=
ss
file, the private key passphrase from an --askpass file, key files read
=
with buffer_read_from_file() (tls-auth, tls-crypt, tls-crypt-v2 and
auth-to=
ken keys), and config files, which may contain inline keys and
<auth-user-p=
ass> credentials=2E

Read key files with a single platform_open() and read(=
) in
buffer_read_from_file(), like buffer_write_file() writes them=2E The
c=
redential and config file readers parse line by line with fgets(), so
give =
stdio a buffer on the stack there with setvbuf() and clear it after
fclose(=
)=2E Reads stay buffered, which matters for read_config_file(): it
also run=
s on every client connect for --client-config-dir and
--client-connect file=
s=2E Also clear the password buffer on the stack in
get_user_pass_cr()=2E

=
Found by scanning freed heap blocks for known secrets: without this change
=
a client freed a 4 KiB stdio buffer holding the --auth-user-pass password,
=
one holding the --askpass passphrase, one holding the tls-crypt-v2 client
k=
ey and one holding the inline key and credentials of its config, and a
serv=
er freed one holding the tls-crypt-v2 server key=2E With this change,
none=
=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: I69b33fb29ea91fa01=
0430de3ae357608fc780ac1
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
--=
-
M src/openvpn/buffer=2Ec
M src/openvpn/misc=2Ec
M src/openvpn/options_par=
se=2Ec
3 files changed, 26 insertions(+), 5 deletions(-)


  git pull ssh:/=
/gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/48/2448/6

diff --git a/=
src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec
index 2059f2a=2E=2E7e18a58 =
100644
--- a/src/openvpn/buffer=2Ec
+++ b/src/openvpn/buffer=2Ec
@@ -1405,1=
6 +1405,19 @@
         return ret;
     }
 
-    FILE *fp =3D platform_fope=
n(filename, "r");
-    if (!fp)
+    /* Used for key files: read() straight=
 into ret instead of going through
+     * stdio, so that no copy of the fi=
le is left in a stdio buffer that
+     * fclose() would free without clear=
ing=2E */
+    int fd =3D platform_open(filename, O_RDONLY, 0);
+    if (fd=
 =3D=3D -1)
     {
         return ret;
     }
 
     const size_t size =3D=
 file_stat=2Est_size;
     ret =3D alloc_buf_gc(size + 1, gc); /* space for=
 trailing \0 */
-    size_t read_size =3D fread(BPTR(&ret), 1, size, fp);
-=
    if (read_size =3D=3D 0)
+    const ssize_t read_size =3D read(fd, BPTR(=
&ret), (unsigned int)size);
+    if (read_size <=3D 0)
     {
         free=
_buf_gc(&ret, gc);
         goto cleanup;
@@ -1423,7 +1426,7 @@
     buf_nu=
ll_terminate(&ret);
 
 cleanup:
-    fclose(fp);
+    close(fd);
     retur=
n ret;
 }
 
diff --git a/src/openvpn/misc=2Ec b/src/openvpn/misc=2Ec
index =
3986a31=2E=2E250ef38 100644
--- a/src/openvpn/misc=2Ec
+++ b/src/openvpn/mi=
sc=2Ec
@@ -277,12 +277,17 @@
                  */
                 FILE *fp=
;
                 char password_buf[USER_PASS_LEN] =3D { '\0' };
+        =
        char iobuf[1024];
 
                 fp =3D platform_fopen(auth_fil=
e, "r");
                 if (!fp)
                 {
                     =
msg(M_ERR, "Error opening '%s' auth file: %s", prefix, auth_file);
        =
         }
+                /* Give stdio our own buffer and clear it after=
 fclose(), so
+                 * that no copy of the credentials is left i=
n a buffer that
+                 * fclose() frees without clearing=2E */
+=
                setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));
 
              =
   if ((flags & GET_USER_PASS_PASSWORD_ONLY) =3D=3D 0)
                 {
@=
@ -323,6 +328,8 @@
                 }
 
                 fclose(fp);
+     =
           secure_memzero(iobuf, sizeof(iobuf));
+                secure_me=
mzero(password_buf, sizeof(password_buf));
 
                 if (!(flags &=
 GET_USER_PASS_PASSWORD_ONLY) && strlen(up->username) =3D=3D 0)
           =
      {
diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/options_pa=
rse=2Ec
index e0a8887=2E=2E9d3fe76 100644
--- a/src/openvpn/options_parse=
=2Ec
+++ b/src/openvpn/options_parse=2Ec
@@ -351,6 +351,7 @@
     FILE *fp;=

     char line[OPTION_LINE_SIZE + 1];
     char *p[MAX_PARMS + 1];
+    ch=
ar iobuf[1024];
 
     ++level;
     if (level <=3D max_recursive_levels)
@=
@ -365,6 +366,15 @@
         }
         if (fp)
         {
+            /* =
The config may contain inline keys and credentials=2E Give stdio
+         =
    * our own buffer and clear it after fclose(), so that no copy is
+     =
        * left in a buffer that fclose() frees without clearing=2E This
+  =
           * also runs for every client connect (--client-config-dir), so
+=
             * keep the reads buffered=2E */
+            if (fp !=3D stdin=
)
+            {
+                setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf))=
;
+            }
             int line_num =3D 0;
             while (fgets=
(line, sizeof(line), fp))
             {
@@ -396,6 +406,7 @@
             i=
f (fp !=3D stdin)
             {
                 fclose(fp);
+            =
    secure_memzero(iobuf, sizeof(iobuf));
             }
         }
       =
  else

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?=
usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchs=
et
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb=
29ea91fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSe=
t: 6
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gr=
eenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ger=
rit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@gree=
nie=2Emuc=2Ede>

--pre47ql9iXI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Hansaem Wi=2E </p>
<p>Han=
saem Wi <strong>uploaded patch set #6</strong> to this change=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Ch=
ange</a></p><p>The following approvals got outdated and were removed:
Build=
-Request+1 by Gert Doering</p><p>The change is no longer submittable: check=
s~ChecksSubmitRule is unsatisfied now=2E</p><pre class=3D"blocks" style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;">Keep credential, =
key and config file contents out of stdio buffers<br><br>fclose() frees the=
 stdio buffer without clearing it, so whatever was read<br>through it stays=
 in freed memory: the password from an --auth-user-pass<br>file, the privat=
e key passphrase from an --askpass file, key files read<br>with buffer_read=
_from_file() (tls-auth, tls-crypt, tls-crypt-v2 and<br>auth-token keys), an=
d config files, which may contain inline keys and<br>&lt;auth-user-pass&gt;=
 credentials=2E<br><br>Read key files with a single platform_open() and rea=
d() in<br>buffer_read_from_file(), like buffer_write_file() writes them=2E =
The<br>credential and config file readers parse line by line with fgets(), =
so<br>give stdio a buffer on the stack there with setvbuf() and clear it af=
ter<br>fclose()=2E Reads stay buffered, which matters for read_config_file(=
): it<br>also runs on every client connect for --client-config-dir and<br>-=
-client-connect files=2E Also clear the password buffer on the stack in<br>=
get_user_pass_cr()=2E<br><br>Found by scanning freed heap blocks for known =
secrets: without this change<br>a client freed a 4 KiB stdio buffer holding=
 the --auth-user-pass password,<br>one holding the --askpass passphrase, on=
e holding the tls-crypt-v2 client<br>key and one holding the inline key and=
 credentials of its config, and a<br>server freed one holding the tls-crypt=
-v2 server key=2E With this change,<br>none=2E<br><br>Assisted-by: Claude C=
ode:claude-opus-5-5<br>Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1=
<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>---<br>M src/=
openvpn/buffer=2Ec<br>M src/openvpn/misc=2Ec<br>M src/openvpn/options_parse=
=2Ec<br>3 files changed, 26 insertions(+), 5 deletions(-)<br><br></pre><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
48/2448/6</pre><pre style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;"><span>diff --git a/src/openvpn/buffer=2Ec b/src/openvpn/buffer=
=2Ec</span><br><span>index 2059f2a=2E=2E7e18a58 100644</span><br><span>--- =
a/src/openvpn/buffer=2Ec</span><br><span>+++ b/src/openvpn/buffer=2Ec</span=
><br><span>@@ -1405,16 +1405,19 @@</span><br><span>         return ret;</sp=
an><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    FILE *fp =3D platform_fopen(filename, &quot;r&quot;);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (!fp)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* Used for key files: rea=
d() straight into ret instead of going through</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+     * stdio, so that no copy of the file is lef=
t in a stdio buffer that</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+     * fclose() would free without clearing=2E */</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    int fd =3D platform_open(filename, O=
_RDONLY, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if =
(fd =3D=3D -1)</span><br><span>     {</span><br><span>         return ret;<=
/span><br><span>     }</span><br><span> </span><br><span>     const size_t =
size =3D file_stat=2Est_size;</span><br><span>     ret =3D alloc_buf_gc(siz=
e + 1, gc); /* space for trailing \0 */</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    size_t read_size =3D fread(BPTR(&amp;ret), 1, size, f=
p);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (read_size =
=3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
ssize_t read_size =3D read(fd, BPTR(&amp;ret), (unsigned int)size);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    if (read_size &lt;=3D 0=
)</span><br><span>     {</span><br><span>         free_buf_gc(&amp;ret, gc)=
;</span><br><span>         goto cleanup;</span><br><span>@@ -1423,7 +1426,7=
 @@</span><br><span>     buf_null_terminate(&amp;ret);</span><br><span> </s=
pan><br><span> cleanup:</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-    fclose(fp);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  close(fd);</span><br><span>     return ret;</span><br><span> }</span><br>=
<span> </span><br><span>diff --git a/src/openvpn/misc=2Ec b/src/openvpn/mis=
c=2Ec</span><br><span>index 3986a31=2E=2E250ef38 100644</span><br><span>---=
 a/src/openvpn/misc=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</span><b=
r><span>@@ -277,12 +277,17 @@</span><br><span>                  */</span><b=
r><span>                 FILE *fp;</span><br><span>                 char pa=
ssword_buf[USER_PASS_LEN] =3D { &#39;\0&#39; };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                char iobuf[1024];</span><br><sp=
an> </span><br><span>                 fp =3D platform_fopen(auth_file, &quo=
t;r&quot;);</span><br><span>                 if (!fp)</span><br><span>     =
            {</span><br><span>                     msg(M_ERR, &quot;Error o=
pening &#39;%s&#39; auth file: %s&quot;, prefix, auth_file);</span><br><spa=
n>                 }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                /* Give stdio our own buffer and clear it after fclose(), =
so</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
* that no copy of the credentials is left in a buffer that</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+                 * fclose() frees wi=
thout clearing=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+                setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));</span><br><span=
> </span><br><span>                 if ((flags &amp; GET_USER_PASS_PASSWORD=
_ONLY) =3D=3D 0)</span><br><span>                 {</span><br><span>@@ -323=
,6 +328,8 @@</span><br><span>                 }</span><br><span> </span><br=
><span>                 fclose(fp);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+                secure_memzero(iobuf, sizeof(iobuf));</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                secure_me=
mzero(password_buf, sizeof(password_buf));</span><br><span> </span><br><spa=
n>                 if (!(flags &amp; GET_USER_PASS_PASSWORD_ONLY) &amp;&amp=
; strlen(up-&gt;username) =3D=3D 0)</span><br><span>                 {</spa=
n><br><span>diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/option=
s_parse=2Ec</span><br><span>index e0a8887=2E=2E9d3fe76 100644</span><br><sp=
an>--- a/src/openvpn/options_parse=2Ec</span><br><span>+++ b/src/openvpn/op=
tions_parse=2Ec</span><br><span>@@ -351,6 +351,7 @@</span><br><span>     FI=
LE *fp;</span><br><span>     char line[OPTION_LINE_SIZE + 1];</span><br><sp=
an>     char *p[MAX_PARMS + 1];</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    char iobuf[1024];</span><br><span> </span><br><span>     ++=
level;</span><br><span>     if (level &lt;=3D max_recursive_levels)</span><=
br><span>@@ -365,6 +366,15 @@</span><br><span>         }</span><br><span>  =
       if (fp)</span><br><span>         {</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            /* The config may contain inline keys and=
 credentials=2E Give stdio</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+             * our own buffer and clear it after fclose(), so that n=
o copy is</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
   * left in a buffer that fclose() frees without clearing=2E This</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+             * also runs for=
 every client connect (--client-config-dir), so</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+             * keep the reads buffered=2E */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (fp !=
=3D stdin)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 setvbuf(fp, iobuf, _IOFBF, sizeof(iobuf));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            }</span><br><span>             int line=
_num =3D 0;</span><br><span>             while (fgets(line, sizeof(line), f=
p))</span><br><span>             {</span><br><span>@@ -396,6 +406,7 @@</spa=
n><br><span>             if (fp !=3D stdin)</span><br><span>             {<=
/span><br><span>                 fclose(fp);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                secure_memzero(iobuf, sizeof(iobuf=
));</span><br><span>             }</span><br><span>         }</span><br><sp=
an>         else</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">change 2448</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I69b33fb29ea9=
1fa010430de3ae357608fc780ac1 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2448 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 6 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmai=
l=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--pre47ql9iXI=--


--===============2244882941893917160==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2244882941893917160==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2244882941893917160==--

