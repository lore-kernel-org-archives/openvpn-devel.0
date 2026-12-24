Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6CE606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KL5fwLDS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Wt6JiA4q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AIXsMX6E;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Y9/kqemv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=4F+1vrDXQUSP384Kqc9ML5GnODSwIQq273f4dqyDmUQ=; b=KL5fwLDSMNi2kYwf0FtTrc0t0d
	MT0p124oaQ01nvq6dwcYmWtICcMqJDmBU7PxiqS+qHBo2qcH641Op+lOKLZ/xHexxrDu2vpW6jKmQ
	WGEfCkpGx0PdASGshlXPlEGkR6RYeoK+wMX6QUp4/YaM+EI+IfPyqH7wfPUEOlz2Xc4Y=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xghwF-000000004qk-1lIh;
	Thu, 24 Dec 2026 12:28:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xghwD-000000004qY-3SHM
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 12:28:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=t9Js9m0qsWkF3/mPj3fBxvbc45smz/vM53+tbhECIT8=; b=Wt6JiA4q+22708WrQtxJu7+kPt
 Ko9pgM0109qQKlfOtJvviLHIxyGH2M5Z1YA6+zwCGz+mVzz1xQg7ckLl/K2sNB+Uz5FUdDHjIzYXd
 suDonqsXfXFGCSs1OE3sqAdlNFPa+u1GH+hg+03mfXu9najZzKKeTHdd6938PBjAjJwc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=t9Js9m0qsWkF3/mPj3fBxvbc45smz/vM53+tbhECIT8=; b=AIXsMX6EhtIaJSbJnojr4a6sn4
 pYn8/wBvXHKeyDtEx47cwTNAx6RS6PCIxYXvgjNXjIUI7UKTB6tnnsvb2ampZCpoAIsHpUs6bSyyz
 82OL6azYoI+CNPfyR2JJ7GfWNsSLN2W5D2L4YDg/8ZpZe+3jAdJY29lEQUsCOOAqT9ns=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xghwB-000000003xU-2WIo for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 12:28:53 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso1799891f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 04:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798115325; x=1798720125; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=t9Js9m0qsWkF3/mPj3fBxvbc45smz/vM53+tbhECIT8=;
 b=Y9/kqemvcZt/b9/RooPJLlRZovGTIdanBP4h2HbxA+vapJYIJFGLGuRWllwvRNdSQx
 x95EhsLaJCqwZF+3+C0kTvB6ci2R4b+T/7kGAvofiiW74nSHZvFMOVS9JxBrb6EWPnAt
 ZK2KiPk7PawN9chqeVbaYibgxjooGY4Rhw+THlVjInY81QUwSOvlFsz9JpsxTJqjusD/
 +1lIg6HS50CjjfMqROKQSCyWADly/QS49prYMLaFXEKAYUj9P4iYBkEQqB20dAY2yIZ2
 tGkbVEiaEQzqUFF3veK9aXQ4/u+1Y5zPs+wAsoNWKO7sjDQT6DY8TjqVkAZAs9Z8E6Od
 cFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798115325; x=1798720125;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t9Js9m0qsWkF3/mPj3fBxvbc45smz/vM53+tbhECIT8=;
 b=ZuHaHMW5gUhHuBfvbssOT9bv0PDGjj2MgMWclXOFr7ufU+Q7Xni2amRyFZhP8cJQZy
 61jmNXq8SDOajplXR0MFsy02jeXEZsk6MllX01pLQN5BnznA05+TQCOTV+k8h09OAuMI
 eXo9M8VkIHwhks6eC9LbfbazCLQtVI581FmG4IXvYZE8GqqwQNeIWzgmgnoECdVjpxiI
 u/PzRb4nxxrbrmwJuJoVoISrfTV0fBE39sQgNRC2dqR4W4KRCmFjbBOvVrurZlKtmhAa
 kkZcCS7VFxINFbjJ5uOKuJA0kzBAiaOl1htDIFv91qcQ7RSF+wS/sHsNmWwmaF+aZhzn
 Z99g==
X-Gm-Message-State: AB4q+uFEqdZ9UoLEnvxu74l+rv90JaeTvihc5O5Fqo/c/Q7zPEoXGcbB
 SEgU6bcYKRziLeW8g5GB68LAwcrKTsUv8jmMNZPwjM6E+0dLy3YLECumJLO8WnHYUiu47qWyEzE
 AyEZxnuD4zitghdYKt3x4tv2yrC+XqG0Nm+hvU3YTamFkyr/QiOPm6YOfFzSML5/SgqXaS8n2vy
 vB2IlhSw==
X-Gm-Gg: AZFdTZcO5hASOJqEHESVZjqpoSkO863MHXKgRo9/gX4VZ8/0uIZ37y+GvyszKFleeVT
 HsuXrhYrlDqXUwh64qLQ7KZeQLlz18NQefPWGWY0UrivhqkLfHt9MeUUYeL8taUHV++rFf7IcoY
 1bIH5VjGvz6tkeZ+oS05eZnsRBHqI6noBhUWSnNCjnIXaB8eEqJEUpcAXfKHM9EIMJeKuU+7RPn
 wJEPctdmoWN1pqfG/ymzDnBHkKUmYDH+VCqr3+8+l4LccK+OWUIphPUNu5/uo2O5wOjZQugm1R5
 OJQw+d5fOaT9hWPqJAbPhEnoKlcC2k/kea6phjCiNL5mbNzJrScgz8PJUxnh/9rurOblAfqd9iX
 wDWiPcj5TBSWB7coCeKbyRCFAQqR+dq9+gfkt8N4QcTtRwt4U3993XfL73emcVC+JiDUTZ627SR
 z6BBylSXlLeUcqyW1mU7EspSfUYr0dOeLER6NhQof3u43cJQ5co2ehZqmTq0YR6GSsKv3UlXQdn
 syoWJ0ItdQIEgqxBE65RZEUKrhZgZPxonPEgJSi9HTkKjLEd4MJJfz1Id2ZgLLSpG1xzu+zxnnm
 onuUKiqq/Lmp9tauUuiwYlvBwTejo58gVCIx76cc30Fn9wJRannvCnxDTs994jKK8PkprOTsKJ5
 FNtVouft93Yie4GMb2aZ/DvIWge3Ef0Qm3jPhwKXgj89zRSo/uAuuucF4nKNcfAi9TvAT6OvqN9
 PPKUvAdh3wCla7uAfQ+9RBNyiG0gWF8vdEoyjmmA==
X-Received: by 2002:a05:6000:26c2:b0:4ef:d876:473f with SMTP id
 ffacd0b85a97d-4effe7bf025mr14389989f8f.56.1798115324677; 
 Thu, 24 Dec 2026 04:28:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ddb8cb2sm12262019f8f.28.2026.12.24.04.28.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:28:44 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 24 Dec 2026 12:28:44 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I69a5934a3a718599875f941260406af8996ad83e
X-Gerrit-Change-Number: 2473
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2473?usp=email>
X-Gerrit-Commit: 7827772d5060aadfb73cf989b7297b9e104a843a
References: <gerrit.1798115322000.I69a5934a3a718599875f941260406af8996ad83e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTE1MzIyMDAwLkk2OWE1OTM0YTNhNzE4NTk5ODc1Zjk0MTI2MDQwNmFmODk5NmFkODNlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3cdb81d2304a60bd53da1350e13b10018aab8c22-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xghwB-000000003xU-2WIo
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Wipe stack copies of
 derived keys and auth-token HMACs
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
Content-Type: multipart/mixed; boundary="===============7707737352207788366=="
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7707737352207788366==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="YPjO4OxMJOM="; charset=UTF-8

--YPjO4OxMJOM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2473?usp=3Demail

to review the following change=2E
=


Change subject: Wipe stack copies of derived keys and auth-token HMACs
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Wipe stack co=
pies of derived keys and auth-token HMACs

Scanning the stack right after t=
hese functions return (gcc 13 at -O2
and -O0, OpenSSL 3=2E5) finds secret b=
ytes they left behind; with this
change the same scan finds none=2E Each ne=
w call clears one copy made by
the function itself:

- ovpn_hkdf_expand(): =
t_prev, the last HKDF output block (32 bytes,
  partly beyond out_len when =
the last block is cut short)=2E
- epoch_key_iterate(): new_epoch_key, the s=
tack copy of the next epoch
  key after it was copied to *epoch_key (32 byt=
es)=2E
- generate_test_crypto_random_key(): key2, the random --test-crypto
=
  keys after init_key_ctx_bi() has consumed them (256 bytes)=2E
- generate_=
auth_token(): sessid and hmac_output, the raw session id and
  HMAC of the =
new token (44 bytes)=2E The heap copies were already
  cleared=2E
- check_h=
mac_token(): hmac_output, the HMAC computed over the presented
  token data=
 (32 bytes)=2E For a forged token this is the valid HMAC for
  the attacker=
 chosen data=2E
- verify_auth_token(): b64decoded, the decoded token (sessi=
on id and
  HMAC)=2E The two early returns become "goto cleanup" so it is c=
leared
  once on every path=2E

In the current epoch callers the two crypto=
_epoch=2Ec copies happen to be
overwritten by the cipher setup that follows=
, so the scan only finds
them when the functions are called on their own; c=
learing them removes
the dependence on that=2E

Assisted-by: Claude Code:cl=
aude-opus-5-5
Change-Id: I69a5934a3a718599875f941260406af8996ad83e
Signed-o=
ff-by: Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/auth_token=2Ec
M=
 src/openvpn/crypto=2Ec
M src/openvpn/crypto_epoch=2Ec
3 files changed, 14 =
insertions(+), 5 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/73/2473/1

diff --git a/src/openvpn/auth_token=2Ec=
 b/src/openvpn/auth_token=2Ec
index d8e599b=2E=2E53aa65e 100644
--- a/src/o=
penvpn/auth_token=2Ec
+++ b/src/openvpn/auth_token=2Ec
@@ -293,6 +293,8 @@
=
         multi->auth_token_initial =3D string_alloc(multi->auth_token, NULL=
);
     }
 
+    secure_memzero(sessid, sizeof(sessid));
+    secure_memzer=
o(hmac_output, sizeof(hmac_output));
     buf_clear(&token);
     buf_clear=
(&session_token);
     gc_free(&gc);
@@ -311,7 +313,9 @@
     hmac_ctx_fina=
l(ctx, hmac_output);
 
     const uint8_t *hmac =3D b64decoded + TOKEN_DATA=
_LEN - 256 / 8;
-    return memcmp_constant_time(&hmac_output, hmac, AUTH_T=
OKEN_HMAC_LEN) =3D=3D 0;
+    bool ret =3D memcmp_constant_time(&hmac_outpu=
t, hmac, AUTH_TOKEN_HMAC_LEN) =3D=3D 0;
+    secure_memzero(hmac_output, si=
zeof(hmac_output));
+    return ret;
 }
 
 unsigned int
@@ -322,6 +326,7 @@=

      * is safe here but a bit overkill
      */
     ASSERT(up && !up->pr=
otected);
+    unsigned int ret =3D 0;
     uint8_t b64decoded[USER_PASS_LE=
N];
     int decoded_len =3D
         openvpn_base64_decode(up->password + =
strlen(SESSION_ID_PREFIX), b64decoded, USER_PASS_LEN);
@@ -333,11 +338,9 @@=

     if (decoded_len !=3D TOKEN_DATA_LEN)
     {
         msg(M_WARN, "ERR=
OR: --auth-token wrong size (%d!=3D%d)", decoded_len, (int)TOKEN_DATA_LEN);=

-        return 0;
+        goto cleanup;
     }
 
-    unsigned int ret =
=3D 0;
-
     const uint8_t *sessid =3D b64decoded;
     const uint8_t *tst=
amp_initial =3D sessid + AUTH_TOKEN_SESSION_ID_LEN;
     const uint8_t *tst=
amp =3D tstamp_initial + sizeof(uint64_t);
@@ -366,7 +369,7 @@
     else
  =
   {
         msg(M_WARN, "--auth-gen-token: HMAC on token from client fail=
ed (%s)", up->username);
-        return 0;
+        goto cleanup;
     }
 =

     /* Accept session tokens only if their timestamp is in the acceptable=
 range
@@ -417,6 +420,9 @@
                     "token=2E");
         ret =
=3D 0;
     }
+
+cleanup:
+    secure_memzero(b64decoded, sizeof(b64decoded=
));
     return ret;
 }
 
diff --git a/src/openvpn/crypto=2Ec b/src/openvpn=
/crypto=2Ec
index a92269d=2E=2E66f07d7 100644
--- a/src/openvpn/crypto=2Ec
=
+++ b/src/openvpn/crypto=2Ec
@@ -1295,6 +1295,7 @@
     generate_key_random=
(&key2=2Ekeys[0]);
     generate_key_random(&key2=2Ekeys[1]);
     init_key=
_ctx_bi(ctx, &key2, KEY_DIRECTION_BIDIRECTIONAL, key_type, key_name);
+    =
secure_memzero(&key2, sizeof(key2));
 }
 
 
diff --git a/src/openvpn/crypto=
_epoch=2Ec b/src/openvpn/crypto_epoch=2Ec
index 40e8cec=2E=2E0b82020 100644=

--- a/src/openvpn/crypto_epoch=2Ec
+++ b/src/openvpn/crypto_epoch=2Ec
@@ -=
68,6 +68,7 @@
     }
     hmac_ctx_cleanup(hmac_ctx);
     hmac_ctx_free(hm=
ac_ctx);
+    secure_memzero(t_prev, sizeof(t_prev));
 }
 
 bool
@@ -131,6 =
+132,7 @@
                       epoch_update_label_len, NULL, 0, new_epoch=
_key=2Eepoch_key,
                       sizeof(new_epoch_key=2Eepoch_key))=
;
     *epoch_key =3D new_epoch_key;
+    secure_memzero(&new_epoch_key, si=
zeof(new_epoch_key));
 }
 
 void

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2473?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I69a5934a3a718599875f941260406af8996ad83e
Gerrit-Change-Num=
ber: 2473
Gerrit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>

--YPjO4OxMJOM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2473?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">Wipe stack copies of derived keys and auth-token HMACs<br><br>Sca=
nning the stack right after these functions return (gcc 13 at -O2<br>and -O=
0, OpenSSL 3=2E5) finds secret bytes they left behind; with this<br>change =
the same scan finds none=2E Each new call clears one copy made by<br>the fu=
nction itself:<br><br>- ovpn_hkdf_expand(): t_prev, the last HKDF output bl=
ock (32 bytes,<br>  partly beyond out_len when the last block is cut short)=
=2E<br>- epoch_key_iterate(): new_epoch_key, the stack copy of the next epo=
ch<br>  key after it was copied to *epoch_key (32 bytes)=2E<br>- generate_t=
est_crypto_random_key(): key2, the random --test-crypto<br>  keys after ini=
t_key_ctx_bi() has consumed them (256 bytes)=2E<br>- generate_auth_token():=
 sessid and hmac_output, the raw session id and<br>  HMAC of the new token =
(44 bytes)=2E The heap copies were already<br>  cleared=2E<br>- check_hmac_=
token(): hmac_output, the HMAC computed over the presented<br>  token data =
(32 bytes)=2E For a forged token this is the valid HMAC for<br>  the attack=
er chosen data=2E<br>- verify_auth_token(): b64decoded, the decoded token (=
session id and<br>  HMAC)=2E The two early returns become &quot;goto cleanu=
p&quot; so it is cleared<br>  once on every path=2E<br><br>In the current e=
poch callers the two crypto_epoch=2Ec copies happen to be<br>overwritten by=
 the cipher setup that follows, so the scan only finds<br>them when the fun=
ctions are called on their own; clearing them removes<br>the dependence on =
that=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<br>Change-Id: I69a5=
934a3a718599875f941260406af8996ad83e<br>Signed-off-by: Hansaem Wi &lt;hansa=
emw@gmail=2Ecom&gt;<br>---<br>M src/openvpn/auth_token=2Ec<br>M src/openvpn=
/crypto=2Ec<br>M src/openvpn/crypto_epoch=2Ec<br>3 files changed, 14 insert=
ions(+), 5 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn refs/changes/73/2473/1</pre><pre style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src=
/openvpn/auth_token=2Ec b/src/openvpn/auth_token=2Ec</span><br><span>index =
d8e599b=2E=2E53aa65e 100644</span><br><span>--- a/src/openvpn/auth_token=2E=
c</span><br><span>+++ b/src/openvpn/auth_token=2Ec</span><br><span>@@ -293,=
6 +293,8 @@</span><br><span>         multi-&gt;auth_token_initial =3D strin=
g_alloc(multi-&gt;auth_token, NULL);</span><br><span>     }</span><br><span=
> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    secure_memzer=
o(sessid, sizeof(sessid));</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    secure_memzero(hmac_output, sizeof(hmac_output));</span><br><spa=
n>     buf_clear(&amp;token);</span><br><span>     buf_clear(&amp;session_t=
oken);</span><br><span>     gc_free(&amp;gc);</span><br><span>@@ -311,7 +31=
3,9 @@</span><br><span>     hmac_ctx_final(ctx, hmac_output);</span><br><sp=
an> </span><br><span>     const uint8_t *hmac =3D b64decoded + TOKEN_DATA_L=
EN - 256 / 8;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    retu=
rn memcmp_constant_time(&amp;hmac_output, hmac, AUTH_TOKEN_HMAC_LEN) =3D=3D=
 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    bool ret =3D=
 memcmp_constant_time(&amp;hmac_output, hmac, AUTH_TOKEN_HMAC_LEN) =3D=3D 0=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    secure_memzero=
(hmac_output, sizeof(hmac_output));</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    return ret;</span><br><span> }</span><br><span> </span>=
<br><span> unsigned int</span><br><span>@@ -322,6 +326,7 @@</span><br><span=
>      * is safe here but a bit overkill</span><br><span>      */</span><br=
><span>     ASSERT(up &amp;&amp; !up-&gt;protected);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    unsigned int ret =3D 0;</span><br><sp=
an>     uint8_t b64decoded[USER_PASS_LEN];</span><br><span>     int decoded=
_len =3D</span><br><span>         openvpn_base64_decode(up-&gt;password + s=
trlen(SESSION_ID_PREFIX), b64decoded, USER_PASS_LEN);</span><br><span>@@ -3=
33,11 +338,9 @@</span><br><span>     if (decoded_len !=3D TOKEN_DATA_LEN)</=
span><br><span>     {</span><br><span>         msg(M_WARN, &quot;ERROR: --a=
uth-token wrong size (%d!=3D%d)&quot;, decoded_len, (int)TOKEN_DATA_LEN);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        return 0;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        goto cleanup;</sp=
an><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-    unsigned int ret =3D 0;</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-</span><br><span>     const uint8_t *sessid =3D b64de=
coded;</span><br><span>     const uint8_t *tstamp_initial =3D sessid + AUTH=
_TOKEN_SESSION_ID_LEN;</span><br><span>     const uint8_t *tstamp =3D tstam=
p_initial + sizeof(uint64_t);</span><br><span>@@ -366,7 +369,7 @@</span><br=
><span>     else</span><br><span>     {</span><br><span>         msg(M_WARN=
, &quot;--auth-gen-token: HMAC on token from client failed (%s)&quot;, up-&=
gt;username);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        go=
to cleanup;</span><br><span>     }</span><br><span> </span><br><span>     /=
* Accept session tokens only if their timestamp is in the acceptable range<=
/span><br><span>@@ -417,6 +420,9 @@</span><br><span>                     &q=
uot;token=2E&quot;);</span><br><span>         ret =3D 0;</span><br><span>  =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+cleanup:</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    secure_memzero(b64decoded, sizeof(b64deco=
ded));</span><br><span>     return ret;</span><br><span> }</span><br><span>=
 </span><br><span>diff --git a/src/openvpn/crypto=2Ec b/src/openvpn/crypto=
=2Ec</span><br><span>index a92269d=2E=2E66f07d7 100644</span><br><span>--- =
a/src/openvpn/crypto=2Ec</span><br><span>+++ b/src/openvpn/crypto=2Ec</span=
><br><span>@@ -1295,6 +1295,7 @@</span><br><span>     generate_key_random(&=
amp;key2=2Ekeys[0]);</span><br><span>     generate_key_random(&amp;key2=2Ek=
eys[1]);</span><br><span>     init_key_ctx_bi(ctx, &amp;key2, KEY_DIRECTION=
_BIDIRECTIONAL, key_type, key_name);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    secure_memzero(&amp;key2, sizeof(key2));</span><br><sp=
an> }</span><br><span> </span><br><span> </span><br><span>diff --git a/src/=
openvpn/crypto_epoch=2Ec b/src/openvpn/crypto_epoch=2Ec</span><br><span>ind=
ex 40e8cec=2E=2E0b82020 100644</span><br><span>--- a/src/openvpn/crypto_epo=
ch=2Ec</span><br><span>+++ b/src/openvpn/crypto_epoch=2Ec</span><br><span>@=
@ -68,6 +68,7 @@</span><br><span>     }</span><br><span>     hmac_ctx_clean=
up(hmac_ctx);</span><br><span>     hmac_ctx_free(hmac_ctx);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    secure_memzero(t_prev, sizeof(t=
_prev));</span><br><span> }</span><br><span> </span><br><span> bool</span><=
br><span>@@ -131,6 +132,7 @@</span><br><span>                       epoch_u=
pdate_label_len, NULL, 0, new_epoch_key=2Eepoch_key,</span><br><span>      =
                 sizeof(new_epoch_key=2Eepoch_key));</span><br><span>     *=
epoch_key =3D new_epoch_key;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    secure_memzero(&amp;new_epoch_key, sizeof(new_epoch_key));</sp=
an><br><span> }</span><br><span> </span><br><span> void</span><br></pre><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2473?u=
sp=3Demail">change 2473</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2473?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I69a5934a3a718599875f941260406af8996ad83e </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2473 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body><=
/html>
--YPjO4OxMJOM=--


--===============7707737352207788366==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7707737352207788366==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7707737352207788366==--

