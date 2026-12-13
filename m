Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A92606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eQbWdzbA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hn4d0F0+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hhhGVDu1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KV5lQap8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0ryL7bxvrdOGpBlEsxYRlZjO5dl0ivfj081iARdFsbM=; b=eQbWdzbAr/eU40A+A146K+tHeY
	Xb/qfP1MfNk9pgXzNfsh/cQijm1YytlruvSPAcZ38MVCI8cTe+D1Y3JXNphpP4yeQosKMwiHLzvOC
	zfs/0grMxFGsZhWrwpfuHTFzyPXHRYUQjsL7X46nyjsf26OXxCCCfbpRgg0mU3gm9GJc=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmqW-000000002yN-2170;
	Sun, 13 Dec 2026 16:54:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmqT-000000002y5-3ERk
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:54:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=11W4sQ65VugwagdWE6ybNQL+hno5CmJDcjDqTDe/FPY=; b=hn4d0F0+kZSf/0frt6ZjxjDHv+
 zRdTG4o8m9NwwaM2DaUQayKqloHV1NU9y+8Z6BOtpyU9APZH1UthL4+sYhXefncj57+36gOVYy4Rj
 3UmVTwv5JLHaniiLFx6ASVblZBs7aa1AC4fyxrmtHS7P/fKoFQhf+1JNXuw0BbeSyfWY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=11W4sQ65VugwagdWE6ybNQL+hno5CmJDcjDqTDe/FPY=; b=hhhGVDu1DV3zQDO5sN0GzcCWGS
 A8xyN7NOnTuudzraahfEOoNfQIk+h5GxEhJZ35OGCAEf4pOF+ixLq4uf8LvfyglLjRBT0MyM7i9Yh
 VQXTaJ6R8YRK6whjivCOTWUd0VGbadG6pn58Txk7nDnZLhtWOtvZoDwWNp0smnc1tXGE=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmqS-000000005VV-3RKu for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:54:45 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc36c77d2cso7124305e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797180878; x=1797785678; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=11W4sQ65VugwagdWE6ybNQL+hno5CmJDcjDqTDe/FPY=;
 b=KV5lQap8Yo4B5OIZBDX7Bs6dv/kB2FQI78DNwHvLaUH18ytHlvFOMMUq/cDvX5kPRE
 hQ9MkWp9SJghLZq4eCntAIB2HGaRtIGu8EGjqX+/xcF2kMZH9MCzjDoEcEHbu2vrACV9
 7CzPcL80NXUfl5JFZ46mJyJzgO3cFIa4qQkNKPclFy/zZp+l5Lt+jff3kLYVZwgt18cK
 2euBC/WoSv66rcd2L4i6lsw8dlCzKVE4Le3JuyrVAIJru8lS4Fwn5lTpsDFqtdMh9bcN
 0idOSbzepE5EN9FCpJIXeckzV3yNGuHgLCX5HCOM/04XX7zNo12pPk4X9JVBztU83QMe
 txfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180878; x=1797785678;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=11W4sQ65VugwagdWE6ybNQL+hno5CmJDcjDqTDe/FPY=;
 b=p9Q6s2XSNxL3+ug4atClJswYG2ncUPnYPzawPcPr0bNoOCJOUmAJQ4HY6eYWFssTlQ
 qhfi1CH1pobQS30wdyn58rKXHVsd9bc04IUb+hInsm+nrqk0i/VLjxQV1DQbSlt/TTpb
 P+bnHLKxQq0i2q76jvwxETUuRdGvKi7tflXNxyIIa7XmqbcLmtw1nd5PUQsoZ2pOEUiU
 EOPW8QHvhjtuRrSTVNmJYl4E2sdzfthop2qcKKXND8GhjAphTmckPHDYYzARDHGBU3t1
 /aO95lLaDTRvMF1WkOj1w7LGQv+sXf0D/oqzMZPgGbswuHBCMDfM8RFzaSyovIxi0TYe
 k24Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH6A8qv6W8FRoVvDa7ZBj3G00kHTM9Kr4LXc5VolM0/YX53HN7JtcQqLxHeeOW449mmPTPsrkpGmQEHpGuB@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9LGuaz0RGYoKqFFiAa9xpHQPaGu+NpYmR+OFHJvjzCqslKmatK
 Zv6ipi3Lvo5iQW6/AA1r25PchxYA/uJB39al+bGw8uJeT6bADXtqzLKNuuX42q4Zwlnv0kFthVE
 ELwcIN3AiVo8jJEmSwapGNtWHRVV4PqwcktufGlRu+7anVls258usPLksFTxGeY3dM8ua
X-Gm-Gg: AZFdTZfOzbhRbG9dFGYz466kJsrFdWgfxOn7sNPjC0C10/AoEjQ1HmK4QnI3109Y6Hg
 GIGb8wUuz52hRwNAtaPzhfk29xS2MagMmVZSG5JhHJdZapmt6DSBXeduuORh7HOh57gcbWhOFe6
 3gmO9s4nK0iLCikCnL+OSscBuo1nZ5dI0fbwXDDGP5nC9lK4ROmv1fC7WcZMYJ+yU+1DI1CYr84
 IdBY5uqWB+03TaseuDAHYUZe04IhMM45A0lpT8VeEzs4nkOqe0yVkV5b4STMigXhbY496WSrko7
 IiTa2Bz+j9AAprapTnc90T7Nza/iI3qhjTmiKKF7ReYT6nv3XNNXCrlribTzCXFBZIdxv+hlk5f
 BtfknugL5clQrAMY4wr1zPnGGztW3UbEEgMIptJ8uiS1vzeXJhjfDtg3ghoPlYx1NxuojpkWdtm
 /SK4kGqYbPdBfeCRezP2YfuNUrI01qH+C6c3phiDvajHkJJmOmzdd3P/I3Sk3m2rCLadNNqiq4d
 4k69Bi8Eo7c/n9U9sz29eosEY1pOQDsE/mrba8OR5w0qLfIKBI9JcaAC0f/5u1YIb1NZceEH0KU
 D83KB80GaBi8tyF98NxMdybN6YeAkPbwpFYlxYI+RYqRj22gPzArvcS0GM+jfvKNA21PfXTV1mF
 q5wyccx+m3Y0cKq/00TQWzVPGfLNQbGG9WiWPu5RcH8IGVsJ5HwhEs/sda1EIQK7qgp13WU/WCo
 H4YaNfdN+MyuDr8FZ2OeyI1WQRTL6GqCYdvJyT
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bc34d1a582mr75422115e9.9.1797180878086; 
 Sun, 13 Dec 2026 08:54:38 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d261266sm4874810f8f.46.2026.12.13.08.54.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:54:37 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:54:37 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
X-Gerrit-Change-Number: 2421
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2421?usp=email>
X-Gerrit-Commit: aa858db8e7c12fab62826d585f3a283acefc38a3
In-Reply-To: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
References: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk0ZjhkZGEzMWUzZTRjZmQ3Y2E4ODk1ZTA3NzFlNmMzZDBhZjRlN2ZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <23358190732bcfc14c54ce495215a4e4684c74fc-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmqS-000000005VV-3RKu
Subject: [Openvpn-devel] [S] Change in openvpn[master]: buffer: Switch
 buf_parse param size to size_t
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
Content-Type: multipart/mixed; boundary="===============0730047252364910662=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0730047252364910662==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="nT/0BMp4fYw="; charset=UTF-8

--nT/0BMp4fYw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2421?usp=3Demail )

Change subject: buffer: Switch buf_parse pa=
ram size to size_t
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

buffer: Switch buf_parse param size to size_t

Most callers already=
 used it that way, switch the
few remaining ones over=2E

Change-Id: I4f8dd=
a31e3e4cfd7ca8895e0771e6c3d0af4e7fe
Signed-off-by: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421
Message-Id: <2026121=
2212333=2E3730-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42648=2Ehtml
Signed-off-b=
y: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/buffer=2Ec
M sr=
c/openvpn/buffer=2Eh
M src/openvpn/misc=2Ec
M src/openvpn/options_parse=2Ec=

M src/openvpn/pool=2Ec
5 files changed, 9 insertions(+), 17 deletions(-)

=



diff --git a/src/openvpn/buffer=2Ec b/src/openvpn/buffer=2Ec
index c33a9=
87=2E=2E126de0c 100644
--- a/src/openvpn/buffer=2Ec
+++ b/src/openvpn/buffe=
r=2Ec
@@ -780,10 +780,10 @@
  */
 
 bool
-buf_parse(struct buffer *buf, con=
st int delim, char *line, const int size)
+buf_parse(struct buffer *buf, co=
nst int delim, char *line, const size_t size)
 {
     bool eol =3D false;
-=
    int n =3D 0;
+    size_t n =3D 0;
     int c;
 
     ASSERT(size > 0);
=
diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffer=2Eh
index 32b49d3=
=2E=2E09ef677 100644
--- a/src/openvpn/buffer=2Eh
+++ b/src/openvpn/buffer=
=2Eh
@@ -913,7 +913,7 @@
  *         extracted; true otherwise (including w=
hen a delimiter was found
  *         or \c line was truncated)=2E
  */
-bo=
ol buf_parse(struct buffer *buf, const int delim, char *line, const int siz=
e);
+bool buf_parse(struct buffer *buf, const int delim, char *line, const =
size_t size);
 
 /** @name Hex Dump
  *  @brief Output a binary buffer to a=
 hex string and return it=2E
diff --git a/src/openvpn/misc=2Ec b/src/openvp=
n/misc=2Ec
index 9a307a2=2E=2E3986a31 100644
--- a/src/openvpn/misc=2Ec
+++=
 b/src/openvpn/misc=2Ec
@@ -133,7 +133,7 @@
         return NULL;
     }
 
=
-    const int work_len =3D (int)len + 1;
+    const size_t work_len =3D le=
n + 1;
     char *work =3D (char *)gc_malloc(work_len, false, gc);
 
     s=
truct buffer b;
diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/op=
tions_parse=2Ec
index 0a5eae5=2E=2E404f914 100644
--- a/src/openvpn/options=
_parse=2Ec
+++ b/src/openvpn/options_parse=2Ec
@@ -234,17 +234,13 @@
     }=
 u;
 };
 
-#if defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnos=
tic push
-#pragma GCC diagnostic ignored "-Wsign-conversion"
-#endif
-
 sta=
tic bool
-in_src_get(const struct in_src *is, char *line, const int size)
+=
in_src_get(const struct in_src *is, char *line, const size_t size)
 {
     =
if (is->type =3D=3D IS_TYPE_FP)
     {
-        return BOOL_CAST(fgets(line=
, size, is->u=2Efp));
+        ASSERT(size <=3D INT_MAX);
+        return B=
OOL_CAST(fgets(line, (int)size, is->u=2Efp));
     }
     else if (is->type=
 =3D=3D IS_TYPE_BUF)
     {
@@ -284,7 +280,7 @@
         if (!buf_safe(&buf=
, strlen(line) + 1))
         {
             /* Increase buffer size */
-  =
          struct buffer buf2 =3D alloc_buf(buf=2Ecapacity * 2);
+          =
  struct buffer buf2 =3D alloc_buf(buf_forward_capacity_total(&buf) * 2);
 =
            ASSERT(buf_copy(&buf2, &buf));
             buf_clear(&buf);
  =
           free_buf(&buf);
@@ -303,10 +299,6 @@
     return ret;
 }
 
-#if =
defined(__GNUC__) || defined(__clang__)
-#pragma GCC diagnostic pop
-#endif=

-
 static int
 check_inline_file(const struct in_src *is, char *p[], struc=
t gc_arena *gc)
 {
diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec=

index eafd553=2E=2E9ee7601 100644
--- a/src/openvpn/pool=2Ec
+++ b/src/ope=
nvpn/pool=2Ec
@@ -589,7 +589,7 @@
 void
 ifconfig_pool_read(struct ifconfig=
_pool_persist *persist, struct ifconfig_pool *pool)
 {
-    const int buf_s=
ize =3D 128;
+    const size_t buf_size =3D 128;
 
     update_time();
 

-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8=
895e0771e6c3d0af4e7fe
Gerrit-Change-Number: 2421
Gerrit-PatchSet: 3
Gerrit-=
Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <r=
azvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>

--nT/0BMp4fYw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2421?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">buffer: Switch buf_parse param siz=
e to size_t<br><br>Most callers already used it that way, switch the<br>few=
 remaining ones over=2E<br><br>Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d=
0af4e7fe<br>Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt=
;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL:=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421<br>Message-Id: &lt;2026121=
2212333=2E3730-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-arc=
hive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42648=2Ehtml<br>Signe=
d-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/open=
vpn/buffer=2Ec<br>M src/openvpn/buffer=2Eh<br>M src/openvpn/misc=2Ec<br>M s=
rc/openvpn/options_parse=2Ec<br>M src/openvpn/pool=2Ec<br>5 files changed, =
9 insertions(+), 17 deletions(-)<br><br></pre>
<pre style=3D"font-family: m=
onospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/=
buffer=2Ec b/src/openvpn/buffer=2Ec</span><br><span>index c33a987=2E=2E126d=
e0c 100644</span><br><span>--- a/src/openvpn/buffer=2Ec</span><br><span>+++=
 b/src/openvpn/buffer=2Ec</span><br><span>@@ -780,10 +780,10 @@</span><br><=
span>  */</span><br><span> </span><br><span> bool</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-buf_parse(struct buffer *buf, const int delim, =
char *line, const int size)</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+buf_parse(struct buffer *buf, const int delim, char *line, const si=
ze_t size)</span><br><span> {</span><br><span>     bool eol =3D false;</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    int n =3D 0;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    size_t n =3D 0;</span><br=
><span>     int c;</span><br><span> </span><br><span>     ASSERT(size &gt; =
0);</span><br><span>diff --git a/src/openvpn/buffer=2Eh b/src/openvpn/buffe=
r=2Eh</span><br><span>index 32b49d3=2E=2E09ef677 100644</span><br><span>---=
 a/src/openvpn/buffer=2Eh</span><br><span>+++ b/src/openvpn/buffer=2Eh</spa=
n><br><span>@@ -913,7 +913,7 @@</span><br><span>  *         extracted; true=
 otherwise (including when a delimiter was found</span><br><span>  *       =
  or \c line was truncated)=2E</span><br><span>  */</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-bool buf_parse(struct buffer *buf, const in=
t delim, char *line, const int size);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+bool buf_parse(struct buffer *buf, const int delim, char =
*line, const size_t size);</span><br><span> </span><br><span> /** @name Hex=
 Dump</span><br><span>  *  @brief Output a binary buffer to a hex string an=
d return it=2E</span><br><span>diff --git a/src/openvpn/misc=2Ec b/src/open=
vpn/misc=2Ec</span><br><span>index 9a307a2=2E=2E3986a31 100644</span><br><s=
pan>--- a/src/openvpn/misc=2Ec</span><br><span>+++ b/src/openvpn/misc=2Ec</=
span><br><span>@@ -133,7 +133,7 @@</span><br><span>         return NULL;</s=
pan><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-    const int work_len =3D (int)len + 1;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    const size_t work_len =3D len + 1=
;</span><br><span>     char *work =3D (char *)gc_malloc(work_len, false, gc=
);</span><br><span> </span><br><span>     struct buffer b;</span><br><span>=
diff --git a/src/openvpn/options_parse=2Ec b/src/openvpn/options_parse=2Ec<=
/span><br><span>index 0a5eae5=2E=2E404f914 100644</span><br><span>--- a/src=
/openvpn/options_parse=2Ec</span><br><span>+++ b/src/openvpn/options_parse=
=2Ec</span><br><span>@@ -234,17 +234,13 @@</span><br><span>     } u;</span>=
<br><span> };</span><br><span> </span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-#if defined(__GNUC__) || defined(__clang__)</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic push</span><br><span=
 style=3D"color: hsl(0, 100%, 40%);">-#pragma GCC diagnostic ignored &quot;=
-Wsign-conversion&quot;</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan> static bool</span><br><span style=3D"color: hsl(0, 100%, 40%);">-in_sr=
c_get(const struct in_src *is, char *line, const int size)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+in_src_get(const struct in_src *is, =
char *line, const size_t size)</span><br><span> {</span><br><span>     if (=
is-&gt;type =3D=3D IS_TYPE_FP)</span><br><span>     {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        return BOOL_CAST(fgets(line, size, =
is-&gt;u=2Efp));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
     ASSERT(size &lt;=3D INT_MAX);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return BOOL_CAST(fgets(line, (int)size, is-&gt;u=2Ef=
p));</span><br><span>     }</span><br><span>     else if (is-&gt;type =3D=
=3D IS_TYPE_BUF)</span><br><span>     {</span><br><span>@@ -284,7 +280,7 @@=
</span><br><span>         if (!buf_safe(&amp;buf, strlen(line) + 1))</span>=
<br><span>         {</span><br><span>             /* Increase buffer size *=
/</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            struct b=
uffer buf2 =3D alloc_buf(buf=2Ecapacity * 2);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+            struct buffer buf2 =3D alloc_buf(buf_=
forward_capacity_total(&amp;buf) * 2);</span><br><span>             ASSERT(=
buf_copy(&amp;buf2, &amp;buf));</span><br><span>             buf_clear(&amp=
;buf);</span><br><span>             free_buf(&amp;buf);</span><br><span>@@ =
-303,10 +299,6 @@</span><br><span>     return ret;</span><br><span> }</span=
><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#if defin=
ed(__GNUC__) || defined(__clang__)</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#pragma GCC diagnostic pop</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-#endif</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-</span><br><span> static int</span><br><span> check_inline_file(const st=
ruct in_src *is, char *p[], struct gc_arena *gc)</span><br><span> {</span><=
br><span>diff --git a/src/openvpn/pool=2Ec b/src/openvpn/pool=2Ec</span><br=
><span>index eafd553=2E=2E9ee7601 100644</span><br><span>--- a/src/openvpn/=
pool=2Ec</span><br><span>+++ b/src/openvpn/pool=2Ec</span><br><span>@@ -589=
,7 +589,7 @@</span><br><span> void</span><br><span> ifconfig_pool_read(stru=
ct ifconfig_pool_persist *persist, struct ifconfig_pool *pool)</span><br><s=
pan> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    const int b=
uf_size =3D 128;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const size_t buf_size =3D 128;</span><br><span> </span><br><span>     upda=
te_time();</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2421?usp=3Demail">change 2421</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895=
e0771e6c3d0af4e7fe </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2421 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenhel=
d=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>

</body></html>
--nT/0BMp4fYw=--


--===============0730047252364910662==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0730047252364910662==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0730047252364910662==--

