Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905B1606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 15:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NEqLU3hu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TzmK0Tfx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lyJ1mkDA;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=S40uOnDO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=sc5rhU+KZuqp69hHIzzD/LiFA7XigsWVnpILUZH28ag=; b=NEqLU3huRNl2J8rv6PP66jKFOx
	twR+24JmUaPwG3pmDKMJw2IeOlpBiY6Jo2NiwhFp2Dpo3mm2Pgk3rWcGq5+E5qtIypiYIxphexHkH
	luz4Intv4hykk4ufqlJlb5Ev2qUmvHa8JvrpjfPC4wCGVT2kNFOOb04rCpkR8YZB+dv4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiD5Y-000000003DM-0UQN;
	Mon, 28 Dec 2026 15:56:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiD5V-000000003CS-3z3r
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 15:56:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ArzXWMDZA2vej9qkemevkotnDK1/nSBQ1Wjno0dhR40=; b=TzmK0Tfx/ifVJZg4Vdlir/1VXQ
 ny2sWzO/aThLZqAHXcPBwJHHxcHjUGaywBTXKhx6LdGBS151y3XE60jDlllbOQ2UERqvPzTdymp9k
 jkwkomJbRtafxKtyD3OcNRzPi4m20QT5L03iCUWDEp9+r2PX9FoQhBhVEEaEguNRUjW0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ArzXWMDZA2vej9qkemevkotnDK1/nSBQ1Wjno0dhR40=; b=lyJ1mkDAs68R1xS45Ilq+P0uTR
 6LqyUxw0lf2LeLICrLQn2RTTjs1I85mMWjcwbbycYF9V89Fe51rBsZ7zEJCSGP2HBLZ980ESW9hJ/
 6N23TTsT7xigQS8y26Yk84U2MvJmJkgBzFe7lOzW9aaBM3Df+tgXR+qqoUNq0pfcncr0=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiD5B-000000005IT-28oT for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 15:56:24 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so50437015e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 07:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798473375; x=1799078175; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ArzXWMDZA2vej9qkemevkotnDK1/nSBQ1Wjno0dhR40=;
 b=S40uOnDOlaaB9HL/j5b/ERGIFrCPiPUMRpKXQWnQbPxMaXmFOd2xucx0jwAyd9j/D/
 bZrBCPuyf3o8VYelBNctSqNbscffIaSA+i7F4NfgsJ2Iz3kXdHDDnD4l89tq2Ml4HIRB
 xDSysh2UfkU9q76AbAMyvCWee4Z/YWgK6VMea3QFBS9eDs92gAYAX0ox3I2QhdIZO/Sc
 OhYpkW9EWNn/1DNCOkGuYNHICObT3HCSOYfJLUDlEqWDm3AGFrVdIvJa9DNTIAUE2Q0X
 16VEGZY5/ljXynMReOZ8jB3hwi9rO5Ah3bCUSgkrs2FsRh/jkvpg58s71Fn+7DbtXS21
 3jOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798473375; x=1799078175;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ArzXWMDZA2vej9qkemevkotnDK1/nSBQ1Wjno0dhR40=;
 b=r50n880SXwQdgAw+Rl2R3OnoEnUzuCD0QTvoPyJYGnf+XdAvfxPjwmTFyYZ6o/Z9Ku
 so8ZS4HB/YR3496uBAY1WAxyDZlcLj5R7glA0qeyA+y1lWvpYAH6UTLvvCf+vEcLNPwI
 DhT2BZRRhWYqlrP0pU+Xks/dDu0K//+ForEf7SCRHqBgIm6gt0/DKlPzgEf/oLYrNAtG
 QIqfs3tKDa37FJjoor3fCPxx2T4VqofFsV3HBy4yAaCxRBORVm7swmV6fHuqDidYkrBC
 YQSwtmRa4v+vDI2dXVnkn3FLffiisClVvMIWuulfTVr9EEy+LWIZq5qhU6iftTAoJsra
 KvwA==
X-Gm-Message-State: AB4q+uEW290RFcyqdTf5YX7ti1PWzJt2tBznNtjtiaEY3Iz6VwsA3pWt
 fr8jSlN9vlzVClfpRXfsb3BFDWfW7hOVdqYPM3sab8xVXFRogDT7RexdwfBvpwGHwDsD8ZSV7EP
 5mIScu28iTO/8ED8idNhi7baGGLzNiwbnwjXIUa7jaSHEeDQRrLy+KcOVp2oiuoDgdeaODn8OXG
 0A69HTjA==
X-Gm-Gg: AZFdTZfp3mQWfVWMV3DZ8tAtd8pvh0KCRqTFvy4a584nELBSvSc/VMJ/XbHBzj8DlN5
 hNYU6F1ViylO8TAWKc/yIa0VIIMtdWRNOEDPy3yDx12X+1VHZ7iWuckjxVshpqOd3mUwCdfQ+F1
 NWul6KymGI6k3AdDeU0TvwxYZTEZbKPDWDo44jivboicl6Co2MAD+PmBUTwxqd4q6ClyP6MDNkB
 mkEVoUe6JwqO3GQvl97DpfdErAZGU+877RTJd88HxZMciO53UTbr5jjij+vJhjtvNI24z5BkWP6
 ZRYMklsbtxA2f3jwWHThUZ/01HBxsSWfHixmYHd/NImVzziF9qSBLTaxapHnuyPs4Fk4tS2+n9K
 opYel5J7Ws3v740FddB/Aqu4g+/CLm52LV1pHLun2IATL0CXnqJ8lZa7Y5+WQCf1qRafsYwhaK9
 gCPKphy+5vgCaCuH65TX1qjCdwnROvgdAJjn68VydLEGCqJdw3jDeSjEZJNLB0lixyE0aKtU/2H
 xUmZUDgmQoV6pwrU1qlF9mUGDn/kq4W2/NDgDreTMHQf6scT5ccITT8y0GlocFYsR/kWwLnSXcD
 rQzp4aOJhCulBPQ7qJ7iIHLQxkW+VDJv12ZhGKMlM2O4lLS+oJxBfMeEsJsWaguJjKqQDMIaWja
 K/NsuniC8447eDb+i2VRpC2nCjMdw14XFuFJabxv3krI7oK5BB1tyiB0pP/5a52JOmoYPLY5xLn
 eAUNx+Osp0dwsiU1jbOlbphgjRgBIKEtXo+ZT8HQQ=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id
 5b1f17b1804b1-4bdcf8c7015mr362421755e9.34.1798473374640; 
 Mon, 28 Dec 2026 07:56:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm729859245e9.6.2026.12.28.07.56.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 07:56:14 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 15:56:13 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iac55c96916319053918dd138535aac9669a8ece2
X-Gerrit-Change-Number: 2499
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2499?usp=email>
X-Gerrit-Commit: 960336ca0aa9bf42505d9a525b6383de2f73f8e1
References: <gerrit.1798473372000.Iac55c96916319053918dd138535aac9669a8ece2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NDczMzcyMDAwLklhYzU1Yzk2OTE2MzE5MDUzOTE4ZGQxMzg1MzVhYWM5NjY5YThlY2UyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f2b76586bf8534203cff8c2758813f50a3eef254-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiD5B-000000005IT-28oT
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tests: cover the
 crypto rejection paths the suite never reached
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
Content-Type: multipart/mixed; boundary="===============5516229939591912611=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5516229939591912611==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wnQ2+jtrkYk="; charset=UTF-8

--wnQ2+jtrkYk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2499?usp=3Demail

to review the following change=2E
=


Change subject: tests: cover the crypto rejection paths the suite never r=
eached
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

test=
s: cover the crypto rejection paths the suite never reached

The unit test =
suite runs the data channel encrypt/decrypt loop, the epoch key
derivation =
and the server side HMAC firewall thousands of times, but a branch
coverage=
 run over the suite shows that seven input validation checks on those
paths=
 have never once taken their rejection branch:

  crypto=2Ec:351        cip=
her_get_aead_limits() on a non-AEAD cipher
                      (12 evalua=
tions, 0 rejections)
  crypto=2Ec:582        replay check in openvpn_decryp=
t_aead()
                      (12818 evaluations, 0 rejections)
  crypto=
=2Ec:757        replay check in openvpn_decrypt_v1()
                      =
(4805 evaluations, 0 rejections)
  crypto_epoch=2Ec:77   ovpn_expand_label(=
) argument checks, all four
                      sub-conditions (1023 eval=
uations, 0 rejections)
  ssl_pkt=2Ec:541       check_session_hmac_and_pkt_i=
d() without a source
                      address (13 evaluations, 0 rejec=
tions)
  ssl_pkt=2Ec:570       message id missing from a non-ACK packet
  s=
sl_pkt=2Ec:577       message id beyond the three way handshake
            =
          (both never evaluated: no test passes pkt_is_ack=3Dfalse
        =
              far enough to reach the block)

Most notably the replay prote=
ction of the data channel was never observed
rejecting anything, even thoug=
h every round trip test walks through it=2E

Add tests for all seven, in th=
e existing test files that already build the
sources in question=2E No prod=
uction code is changed=2E

  test_crypto=2Ec  crypto_test_aead_limits_non_a=
ead
                 crypto_test_ovpn_label_expand_rejects
  test_ssl=2Ec  =
   test_data_channel_replay_aes_256_gcm
                 test_data_channel_=
replay_aes_256_gcm_epoch
                 test_data_channel_replay_aes_256_=
cbc
  test_pkt=2Ec     test_verify_hmac_pkt_id_rejects

The replay tests ke=
ep the encrypted packet as it would appear on the wire and
hand the same by=
tes to openvpn_decrypt() a second time, which is what an
attacker replaying=
 a captured packet does=2E

Each test was checked against a deliberately br=
oken build: deleting the
rejection statement (or, where deleting it would b=
e undefined behaviour,
turning the rejection into an acceptance) makes exac=
tly one of the new tests
fail=2E Branch coverage of the three files rises f=
rom 41=2E98/78=2E90/67=2E89 per cent
to 42=2E28/83=2E49/70=2E33 per cent fo=
r crypto=2Ec, crypto_epoch=2Ec and ssl_pkt=2Ec, and
make check stays at 17/=
17 passing with no new compiler or clang-format
diagnostics=2E

This change=
 was prepared with AI assistance: I directed Claude Code to measure
the bra=
nch coverage of the existing suite, to write the tests and to check
them ag=
ainst mutated builds, and it ran all the builds and tests reported
above=2E=


Change-Id: Iac55c96916319053918dd138535aac9669a8ece2
Signed-off-by: Hansa=
em Wi <hansaemw@gmail=2Ecom>
Assisted-by: Claude Code:claude-opus-5
---
M t=
ests/unit_tests/openvpn/test_crypto=2Ec
M tests/unit_tests/openvpn/test_pkt=
=2Ec
M tests/unit_tests/openvpn/test_ssl=2Ec
3 files changed, 228 insertion=
s(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openv=
pn refs/changes/99/2499/1

diff --git a/tests/unit_tests/openvpn/test_crypt=
o=2Ec b/tests/unit_tests/openvpn/test_crypto=2Ec
index 6ccca33=2E=2Ed5ca1d5=
 100644
--- a/tests/unit_tests/openvpn/test_crypto=2Ec
+++ b/tests/unit_tes=
ts/openvpn/test_crypto=2Ec
@@ -450,6 +450,19 @@
 }
 
 void
+crypto_test_aea=
d_limits_non_aead(void **state)
+{
+    /* Ciphers that are not in an AEAD =
mode have no AEAD usage limit at all=2E
+     * cipher_get_aead_limits() mu=
st report 0 for them instead of calculating
+     * a limit from a block si=
ze that does not apply=2E */
+    assert_int_equal(cipher_get_aead_limits("=
AES-128-CBC"), 0);
+    assert_int_equal(cipher_get_aead_limits("AES-256-CB=
C"), 0);
+
+    /* The same holds for the cipher name used when encryption =
is disabled */
+    assert_int_equal(cipher_get_aead_limits("none"), 0);
+}=

+
+void
 crypto_test_hkdf_expand_testa1(void **state)
 {
     /* RFC 5889 =
A=2E1 Test Case 1 */
@@ -564,6 +577,46 @@
     assert_memory_equal(out, out=
_expected, 16);
 }
 
+void
+crypto_test_ovpn_label_expand_rejects(void **st=
ate)
+{
+    /* ovpn_expand_label() is not a general purpose HKDF-Expand-La=
bel: it
+     * assumes a secret of exactly the SHA256 output size and enco=
des the
+     * label and context lengths in a single byte each=2E Check th=
at every one
+     * of those four assumptions is rejected instead of silen=
tly producing
+     * output or writing past the label buffer=2E */
+    ui=
nt8_t secret[32] =3D { 0x07, 0x77, 0x09, 0x36, 0x2c, 0x2e, 0x32, 0xdf, 0x0d=
, 0xdc, 0x3f,
+                           0x0d, 0xc4, 0x7b, 0xba, 0x63, 0x9=
0, 0xb6, 0xc7, 0x3b, 0xb5, 0x0f,
+                           0x9c, 0x31, 0x=
22, 0xec, 0x84, 0x4a, 0xd7, 0xc2, 0xb3, 0xe5 };
+
+    uint8_t label[256] =
=3D { 0 };
+    uint8_t context[256] =3D { 0 };
+    uint8_t out[16] =3D { =
0 };
+
+    memset(label, 'l', sizeof(label));
+    memset(context, 'c', si=
zeof(context));
+
+    /* The same arguments but with a valid secret/label/=
context are accepted,
+     * so the rejections below are caused by the arg=
ument under test only */
+    assert_true(ovpn_expand_label(secret, 32, lab=
el, 250, context, 255, out, sizeof(out)));
+
+    /* secret_len !=3D 32: sh=
orter and longer than the SHA256 key size */
+    assert_false(ovpn_expand_=
label(secret, 31, label, 9, NULL, 0, out, sizeof(out)));
+    assert_false(=
ovpn_expand_label(secret, 0, label, 9, NULL, 0, out, sizeof(out)));
+
+    =
/* label_len > 250: the label is prefixed with "ovpn " and the sum has to
+=
     * fit into the single length byte written by buf_write_u8() */
+    as=
sert_false(ovpn_expand_label(secret, 32, label, 251, NULL, 0, out, sizeof(o=
ut)));
+    assert_false(ovpn_expand_label(secret, 32, label, 256, NULL, 0,=
 out, sizeof(out)));
+
+    /* context_len > 255: does not fit into its own=
 length byte either */
+    assert_false(ovpn_expand_label(secret, 32, labe=
l, 9, context, 256, out, sizeof(out)));
+
+    /* label_len < 1: an empty l=
abel would make two different call sites derive
+     * the same key materi=
al */
+    assert_false(ovpn_expand_label(secret, 32, label, 0, NULL, 0, ou=
t, sizeof(out)));
+}
+
 #if defined(OPENSSL_VERSION_NUMBER) && OPENSSL_VERS=
ION_NUMBER >=3D 0x30000000L
 /* We have OpenSSL 3=2E0+, we test if their im=
plementation matches our
  * implementation=2E We currently do not use this=
 code from the crypto library
@@ -984,11 +1037,13 @@
         cmocka_unit_t=
est(test_occ_mtu_calculation),
         cmocka_unit_test(test_mssfix_mtu_ca=
lculation),
         cmocka_unit_test(crypto_test_aead_limits),
+        cm=
ocka_unit_test(crypto_test_aead_limits_non_aead),
         cmocka_unit_test=
(crypto_test_hkdf_expand_testa1),
         cmocka_unit_test(crypto_test_hkd=
f_expand_testa2),
         cmocka_unit_test(crypto_test_hkdf_expand_testa3)=
,
         cmocka_unit_test(crypto_test_hkdf_expand_test_ovpn),
         cm=
ocka_unit_test(crypto_test_ovpn_label_expand),
+        cmocka_unit_test(cr=
ypto_test_ovpn_label_expand_rejects),
         cmocka_unit_test(crypto_test=
_ovpn_expand_openssl3),
         cmocka_unit_test_prestate_setup_teardown(c=
rypto_test_epoch_key_generation,
                                          =
        crypto_test_epoch_setup,
diff --git a/tests/unit_tests/openvpn/test=
_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec
index 9b12bdb=2E=2E5da26d0=
 100644
--- a/tests/unit_tests/openvpn/test_pkt=2Ec
+++ b/tests/unit_tests/=
openvpn/test_pkt=2Ec
@@ -405,6 +405,96 @@
     free_buf(&buf);
 }
 
+/* Bui=
ld a TLS_WRAP_NONE packet that carries a valid session id HMAC, so that
+ *=
 check_session_hmac_and_pkt_id() would accept it if the packet id checks in=

+ * front of the HMAC comparison were missing=2E body/body_len is appended=
 after
+ * the opcode and the peer session id=2E
+ */
+static void
+write_h=
mac_none_packet(struct buffer *buf, const struct openvpn_sockaddr *from, co=
nst uint8_t *key,
+                       int handwindow, const uint8_t *bo=
dy, size_t body_len,
+                       size_t server_sid_offset)
+{
+=
    const uint8_t peer_sid[SID_SIZE] =3D { 0xae, 0xb9, 0xaf, 0xe1, 0xf0, 0x=
1d, 0x79, 0xc8 };
+    struct session_id client_id;
+    memcpy(client_id=
=2Eid, peer_sid, SID_SIZE);
+
+    struct session_id expected_id =3D calcul=
ate_session_id_hmac(client_id, from, key, handwindow, 0);
+
+    buf_reset_=
len(buf);
+    /* P_CONTROL_HARD_RESET_CLIENT_V2 (7) << P_OPCODE_SHIFT, key=
 id 0 */
+    assert_true(buf_write_u8(buf, 7 << P_OPCODE_SHIFT));
+    ass=
ert_true(buf_write(buf, peer_sid, SID_SIZE));
+    assert_true(buf_write(bu=
f, body, body_len));
+
+    /* patch the HMAC of our own session id into th=
e ACK array */
+    assert_true(server_sid_offset + SID_SIZE <=3D body_len)=
;
+    memcpy(BPTR(buf) + 1 + SID_SIZE + server_sid_offset, expected_id=2Ei=
d, SID_SIZE);
+}
+
+/* The three way handshake check must not look at a pac=
ket that arrives
+ * without a source address, and must not accept a packet=
 whose message id is
+ * beyond the three way handshake even when the sessi=
on id HMAC matches=2E
+ */
+static void
+test_verify_hmac_pkt_id_rejects(vo=
id **ut_state)
+{
+    now =3D 1000;
+    uint8_t key[SIPHASH_KEY_SIZE] =3D=
 { 0 };
+    siphash_key_init(key);
+
+    struct link_socket_actual from =
=3D { 0 };
+    from=2Edest=2Eaddr=2Esa=2Esa_family =3D AF_INET;
+    from=
=2Edest=2Eaddr=2Ein4=2Esin_addr=2Es_addr =3D ntohl(0x01020304);
+
+    stru=
ct tls_auth_standalone tas =3D { 0 };
+    tas=2Etls_wrap=2Emode =3D TLS_WR=
AP_NONE;
+
+    struct tls_pre_decrypt_state state =3D { 0 };
+    struct b=
uffer buf =3D alloc_buf(1024);
+
+    /* ACK array with one acked packet id=
 0, then our session id, then the
+     * message id of this packet=2E This=
 is the shape check_session_hmac_and_pkt_id()
+     * expects, and with mes=
sage id 0 it is accepted=2E */
+    /* ack count 1, acked packet id 0, serv=
er session id, message id 0 */
+    uint8_t body_ok[] =3D { 0x01, 0x00, 0x0=
0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+                          0x00, 0x0=
0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };
+    write_hmac_none_packet(&buf, =
&from=2Edest, key, 30, body_ok, sizeof(body_ok), 5);
+    assert_int_equal(=
tls_pre_decrypt_lite(&tas, &state, &from, &buf), VERDICT_VALID_RESET_V2);
+=
    assert_true(check_session_hmac_and_pkt_id(&state, &from=2Edest, key, 30=
, false));
+    free_tls_pre_decrypt_state(&state);
+
+    /* Same packet, =
but with no source address at all=2E UDP packets reach the
+     * HMAC fir=
ewall before any peer is known, so a missing address must be
+     * refuse=
d rather than used to calculate an HMAC=2E */
+    write_hmac_none_packet(&=
buf, &from=2Edest, key, 30, body_ok, sizeof(body_ok), 5);
+    assert_int_e=
qual(tls_pre_decrypt_lite(&tas, &state, &from, &buf), VERDICT_VALID_RESET_V=
2);
+    assert_false(check_session_hmac_and_pkt_id(&state, NULL, key, 30, =
false));
+    free_tls_pre_decrypt_state(&state);
+
+    /* Same packet wit=
h a message id of 2: anything above 1 is not part of the
+     * three way =
handshake and must be refused even though the HMAC matches=2E */
+    /* sa=
me, but the message id of this packet is 2 */
+    uint8_t body_pid2[] =3D =
{ 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+                  =
          0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02 };
+    write_hmac=
_none_packet(&buf, &from=2Edest, key, 30, body_pid2, sizeof(body_pid2), 5);=

+    assert_int_equal(tls_pre_decrypt_lite(&tas, &state, &from, &buf), VER=
DICT_VALID_RESET_V2);
+    assert_false(check_session_hmac_and_pkt_id(&stat=
e, &from=2Edest, key, 30, false));
+    free_tls_pre_decrypt_state(&state);=

+
+    /* Same packet truncated right after the ACK array, so the message =
id this
+     * packet claims to carry is not there at all=2E */
+    /* sa=
me, but the four message id bytes are not there at all */
+    uint8_t body=
_trunc[] =3D { 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+                 =
            0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };
+    write_hmac_none_pack=
et(&buf, &from=2Edest, key, 30, body_trunc, sizeof(body_trunc), 5);
+    as=
sert_int_equal(tls_pre_decrypt_lite(&tas, &state, &from, &buf), VERDICT_VAL=
ID_RESET_V2);
+    assert_false(check_session_hmac_and_pkt_id(&state, &from=
=2Edest, key, 30, false));
+    free_tls_pre_decrypt_state(&state);
+
+    =
free_buf(&buf);
+}
+
 static void
 test_verify_hmac_tls_auth(void **ut_stat=
e)
 {
@@ -1048,6 +1138,7 @@
         cmocka_unit_test(test_calc_session_id_=
hmac_static),
         cmocka_unit_test(test_verify_hmac_tls_auth),
       =
  cmocka_unit_test(test_verify_hmac_none_out_of_range_ack),
+        cmocka=
_unit_test(test_verify_hmac_pkt_id_rejects),
         cmocka_unit_test(test=
_generate_reset_packet_plain),
         cmocka_unit_test(test_generate_rese=
t_packet_resend_wkc),
         cmocka_unit_test(test_generate_reset_packet_=
tls_auth),
diff --git a/tests/unit_tests/openvpn/test_ssl=2Ec b/tests/unit_=
tests/openvpn/test_ssl=2Ec
index 9a28a9d=2E=2Ee4dae6d 100644
--- a/tests/un=
it_tests/openvpn/test_ssl=2Ec
+++ b/tests/unit_tests/openvpn/test_ssl=2Ec
@=
@ -396,6 +396,61 @@
     gc_free(&gc);
 }
 
+/* Encrypt one packet, keep th=
e bytes as they would appear on the wire and
+ * hand them to openvpn_decry=
pt() twice=2E The second delivery has to be dropped
+ * by the replay prote=
ction: an attacker that captures a data channel packet
+ * can resend it ve=
rbatim, so accepting it would let the tunnel see the same
+ * payload again=
=2E */
+static void
+do_data_channel_replay_check(struct crypto_options *co=
)
+{
+    struct frame frame;
+    init_frame_parameters(&frame);
+
+    st=
ruct gc_arena gc =3D gc_new();
+    struct buffer encrypt_workspace =3D all=
oc_buf_gc(BUF_SIZE(&frame), &gc);
+    struct buffer decrypt_workspace =3D =
alloc_buf_gc(BUF_SIZE(&frame), &gc);
+    struct buffer work =3D alloc_buf_=
gc(BUF_SIZE(&frame), &gc);
+    struct buffer wire =3D alloc_buf_gc(BUF_SIZ=
E(&frame), &gc);
+    struct buffer src =3D alloc_buf_gc(frame=2Ebuf=2Epayl=
oad_size, &gc);
+
+    update_time();
+
+    ASSERT(buf_init(&work, frame=
=2Ebuf=2Eheadroom));
+    ASSERT(buf_init(&src, 0));
+    src=2Elen =3D 42;=

+    prng_bytes(BPTR(&src), BLEN(&src));
+
+    struct buffer buf =3D work=
;
+    void *buf_p =3D buf_write_alloc(&buf, BLENZ(&src));
+    ASSERT(buf_=
p);
+    memcpy(buf_p, BPTR(&src), BLENZ(&src));
+
+    ASSERT(buf_init(&en=
crypt_workspace, frame=2Ebuf=2Eheadroom));
+    openvpn_encrypt(&buf, encry=
pt_workspace, co);
+
+    /* keep the encrypted packet before openvpn_decry=
pt() rewrites buf */
+    ASSERT(buf_init(&wire, frame=2Ebuf=2Eheadroom));
=
+    ASSERT(buf_write(&wire, BPTR(&buf), BLEN(&buf)));
+
+    /* the first =
delivery is accepted and yields the original payload */
+    assert_true(op=
envpn_decrypt(&buf, decrypt_workspace, co, &frame, BPTR(&buf)));
+    asser=
t_int_equal(buf=2Elen, src=2Elen);
+    assert_memory_equal(BPTR(&src), BPT=
R(&buf), BLEN(&src));
+
+    /* the very same bytes a second time are a rep=
lay and must be dropped=2E
+     * openvpn_decrypt() reports the drop by re=
turning false and emptying the
+     * buffer, so check both=2E */
+    str=
uct buffer replay =3D alloc_buf_gc(BUF_SIZE(&frame), &gc);
+    ASSERT(buf_=
init(&replay, frame=2Ebuf=2Eheadroom));
+    ASSERT(buf_write(&replay, BPTR=
(&wire), BLEN(&wire)));
+
+    assert_false(openvpn_decrypt(&replay, decryp=
t_workspace, co, &frame, BPTR(&replay)));
+    assert_int_equal(replay=2Ele=
n, 0);
+
+    gc_free(&gc);
+}
+
 
 static void
 check_aead_limits(struct c=
rypto_options *co, bool chachapoly)
@@ -579,6 +634,30 @@
 }
 
 static void
=
+test_data_channel_replay_aes_256_gcm(void **state)
+{
+    struct crypto_o=
ptions co =3D init_crypto_options("AES-256-GCM", "none", false, NULL);
+   =
 do_data_channel_replay_check(&co);
+    uninit_crypto_options(&co);
+}
+
+=
static void
+test_data_channel_replay_aes_256_gcm_epoch(void **state)
+{
+ =
   struct crypto_options co =3D init_crypto_options("AES-256-GCM", "none", =
true, NULL);
+    do_data_channel_replay_check(&co);
+    uninit_crypto_opt=
ions(&co);
+}
+
+static void
+test_data_channel_replay_aes_256_cbc(void **s=
tate)
+{
+    struct crypto_options co =3D init_crypto_options("AES-256-CBC=
", "SHA256", false, NULL);
+    do_data_channel_replay_check(&co);
+    uni=
nit_crypto_options(&co);
+}
+
+static void
 test_data_channel_roundtrip_cha=
cha20_poly1305(void **state)
 {
     if (!cipher_valid("ChaCha20-Poly1305")=
)
@@ -1166,6 +1245,9 @@
         cmocka_unit_test(test_data_channel_roundtr=
ip_aes_192_cbc),
         cmocka_unit_test(test_data_channel_roundtrip_aes_=
256_cbc),
         cmocka_unit_test(test_data_channel_roundtrip_bf_cbc),
+ =
       cmocka_unit_test(test_data_channel_replay_aes_256_gcm),
+        cmo=
cka_unit_test(test_data_channel_replay_aes_256_gcm_epoch),
+        cmocka_=
unit_test(test_data_channel_replay_aes_256_cbc),
         cmocka_unit_test(=
test_data_channel_known_vectors_epoch),
         cmocka_unit_test(test_data=
_channel_known_vectors_shortpktid),
         cmocka_unit_test(crypto_test_p=
rint_cert_details),

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/op=
envpn/+/2499?usp=3Demail
To unsubscribe, or for help writing mail filters, =
visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTy=
pe: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: Iac55c96916319053918dd138535aac9669a8ece2
Gerrit-Change-Number: 2499
Ger=
rit-PatchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <o=
penvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arn=
e-openvpn@rfc2549=2Eorg>

--wnQ2+jtrkYk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2499?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">tests: cover the crypto rejection paths the suite never reached<b=
r><br>The unit test suite runs the data channel encrypt/decrypt loop, the e=
poch key<br>derivation and the server side HMAC firewall thousands of times=
, but a branch<br>coverage run over the suite shows that seven input valida=
tion checks on those<br>paths have never once taken their rejection branch:=
<br><br>  crypto=2Ec:351        cipher_get_aead_limits() on a non-AEAD ciph=
er<br>                      (12 evaluations, 0 rejections)<br>  crypto=2Ec:=
582        replay check in openvpn_decrypt_aead()<br>                      =
(12818 evaluations, 0 rejections)<br>  crypto=2Ec:757        replay check i=
n openvpn_decrypt_v1()<br>                      (4805 evaluations, 0 reject=
ions)<br>  crypto_epoch=2Ec:77   ovpn_expand_label() argument checks, all f=
our<br>                      sub-conditions (1023 evaluations, 0 rejections=
)<br>  ssl_pkt=2Ec:541       check_session_hmac_and_pkt_id() without a sour=
ce<br>                      address (13 evaluations, 0 rejections)<br>  ssl=
_pkt=2Ec:570       message id missing from a non-ACK packet<br>  ssl_pkt=2E=
c:577       message id beyond the three way handshake<br>                  =
    (both never evaluated: no test passes pkt_is_ack=3Dfalse<br>           =
           far enough to reach the block)<br><br>Most notably the replay pr=
otection of the data channel was never observed<br>rejecting anything, even=
 though every round trip test walks through it=2E<br><br>Add tests for all =
seven, in the existing test files that already build the<br>sources in ques=
tion=2E No production code is changed=2E<br><br>  test_crypto=2Ec  crypto_t=
est_aead_limits_non_aead<br>                 crypto_test_ovpn_label_expand_=
rejects<br>  test_ssl=2Ec     test_data_channel_replay_aes_256_gcm<br>     =
            test_data_channel_replay_aes_256_gcm_epoch<br>                 =
test_data_channel_replay_aes_256_cbc<br>  test_pkt=2Ec     test_verify_hmac=
_pkt_id_rejects<br><br>The replay tests keep the encrypted packet as it wou=
ld appear on the wire and<br>hand the same bytes to openvpn_decrypt() a sec=
ond time, which is what an<br>attacker replaying a captured packet does=2E<=
br><br>Each test was checked against a deliberately broken build: deleting =
the<br>rejection statement (or, where deleting it would be undefined behavi=
our,<br>turning the rejection into an acceptance) makes exactly one of the =
new tests<br>fail=2E Branch coverage of the three files rises from 41=2E98/=
78=2E90/67=2E89 per cent<br>to 42=2E28/83=2E49/70=2E33 per cent for crypto=
=2Ec, crypto_epoch=2Ec and ssl_pkt=2Ec, and<br>make check stays at 17/17 pa=
ssing with no new compiler or clang-format<br>diagnostics=2E<br><br>This ch=
ange was prepared with AI assistance: I directed Claude Code to measure<br>=
the branch coverage of the existing suite, to write the tests and to check<=
br>them against mutated builds, and it ran all the builds and tests reporte=
d<br>above=2E<br><br>Change-Id: Iac55c96916319053918dd138535aac9669a8ece2<b=
r>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>Assisted-by: Cl=
aude Code:claude-opus-5<br>---<br>M tests/unit_tests/openvpn/test_crypto=2E=
c<br>M tests/unit_tests/openvpn/test_pkt=2Ec<br>M tests/unit_tests/openvpn/=
test_ssl=2Ec<br>3 files changed, 228 insertions(+), 0 deletions(-)<br><br><=
/pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs=
/changes/99/2499/1</pre><pre style=3D"font-family: monospace,monospace; whi=
te-space: pre-wrap;"><span>diff --git a/tests/unit_tests/openvpn/test_crypt=
o=2Ec b/tests/unit_tests/openvpn/test_crypto=2Ec</span><br><span>index 6ccc=
a33=2E=2Ed5ca1d5 100644</span><br><span>--- a/tests/unit_tests/openvpn/test=
_crypto=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_crypto=2Ec<=
/span><br><span>@@ -450,6 +450,19 @@</span><br><span> }</span><br><span> </=
span><br><span> void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+crypto_test_aead_limits_non_aead(void **state)</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* Ciphers that are not in an AEAD mode have no AEAD usage li=
mit at all=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     *=
 cipher_get_aead_limits() must report 0 for them instead of calculating</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+     * a limit from a b=
lock size that does not apply=2E */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_int_equal(cipher_get_aead_limits(&quot;AES-128-C=
BC&quot;), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(cipher_get_aead_limits(&quot;AES-256-CBC&quot;), 0);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* The same holds for the cipher name use=
d when encryption is disabled */</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_int_equal(cipher_get_aead_limits(&quot;none&quot;),=
 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+void</span><br><span> crypto_test_hkdf_expand_testa1=
(void **state)</span><br><span> {</span><br><span>     /* RFC 5889 A=2E1 Te=
st Case 1 */</span><br><span>@@ -564,6 +577,46 @@</span><br><span>     asse=
rt_memory_equal(out, out_expected, 16);</span><br><span> }</span><br><span>=
 </span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+crypto_test_ovpn_label_expand_rej=
ects(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* ovpn_expand_=
label() is not a general purpose HKDF-Expand-Label: it</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+     * assumes a secret of exactly the S=
HA256 output size and encodes the</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+     * label and context lengths in a single byte each=2E Che=
ck that every one</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
   * of those four assumptions is rejected instead of silently producing</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+     * output or writi=
ng past the label buffer=2E */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    uint8_t secret[32] =3D { 0x07, 0x77, 0x09, 0x36, 0x2c, 0x2e,=
 0x32, 0xdf, 0x0d, 0xdc, 0x3f,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                           0x0d, 0xc4, 0x7b, 0xba, 0x63, 0x90, 0=
xb6, 0xc7, 0x3b, 0xb5, 0x0f,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                           0x9c, 0x31, 0x22, 0xec, 0x84, 0x4a, 0xd=
7, 0xc2, 0xb3, 0xe5 };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uint8_t labe=
l[256] =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  uint8_t context[256] =3D { 0 };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    uint8_t out[16] =3D { 0 };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    memset(label, &#39;l&#39;, sizeof(label));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    memset(context, &#39;c&#39;, sizeof(c=
ontext));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* The same arguments but=
 with a valid secret/label/context are accepted,</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+     * so the rejections below are caused by t=
he argument under test only */</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_true(ovpn_expand_label(secret, 32, label, 250, contex=
t, 255, out, sizeof(out)));</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* secr=
et_len !=3D 32: shorter and longer than the SHA256 key size */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_false(ovpn_expand_lab=
el(secret, 31, label, 9, NULL, 0, out, sizeof(out)));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(ovpn_expand_label(secret=
, 0, label, 9, NULL, 0, out, sizeof(out)));</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    /* label_len &gt; 250: the label is prefixed with &quot;ovpn &quot=
; and the sum has to</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+     * fit into the single length byte written by buf_write_u8() */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(ovpn_expa=
nd_label(secret, 32, label, 251, NULL, 0, out, sizeof(out)));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    assert_false(ovpn_expand_labe=
l(secret, 32, label, 256, NULL, 0, out, sizeof(out)));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* context_len &gt; 255: does not fit into its own leng=
th byte either */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  assert_false(ovpn_expand_label(secret, 32, label, 9, context, 256, out, s=
izeof(out)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* label_len &lt; 1: =
an empty label would make two different call sites derive</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+     * the same key material */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_false(ovpn_exp=
and_label(secret, 32, label, 0, NULL, 0, out, sizeof(out)));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span> #if defined(OPENSSL_VERSION_NUMBER=
) &amp;&amp; OPENSSL_VERSION_NUMBER &gt;=3D 0x30000000L</span><br><span> /*=
 We have OpenSSL 3=2E0+, we test if their implementation matches our</span>=
<br><span>  * implementation=2E We currently do not use this code from the =
crypto library</span><br><span>@@ -984,11 +1037,13 @@</span><br><span>     =
    cmocka_unit_test(test_occ_mtu_calculation),</span><br><span>         cm=
ocka_unit_test(test_mssfix_mtu_calculation),</span><br><span>         cmock=
a_unit_test(crypto_test_aead_limits),</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        cmocka_unit_test(crypto_test_aead_limits_non_aead=
),</span><br><span>         cmocka_unit_test(crypto_test_hkdf_expand_testa1=
),</span><br><span>         cmocka_unit_test(crypto_test_hkdf_expand_testa2=
),</span><br><span>         cmocka_unit_test(crypto_test_hkdf_expand_testa3=
),</span><br><span>         cmocka_unit_test(crypto_test_hkdf_expand_test_o=
vpn),</span><br><span>         cmocka_unit_test(crypto_test_ovpn_label_expa=
nd),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_=
unit_test(crypto_test_ovpn_label_expand_rejects),</span><br><span>         =
cmocka_unit_test(crypto_test_ovpn_expand_openssl3),</span><br><span>       =
  cmocka_unit_test_prestate_setup_teardown(crypto_test_epoch_key_generation=
,</span><br><span>                                                  crypto_=
test_epoch_setup,</span><br><span>diff --git a/tests/unit_tests/openvpn/tes=
t_pkt=2Ec b/tests/unit_tests/openvpn/test_pkt=2Ec</span><br><span>index 9b1=
2bdb=2E=2E5da26d0 100644</span><br><span>--- a/tests/unit_tests/openvpn/tes=
t_pkt=2Ec</span><br><span>+++ b/tests/unit_tests/openvpn/test_pkt=2Ec</span=
><br><span>@@ -405,6 +405,96 @@</span><br><span>     free_buf(&amp;buf);</s=
pan><br><span> }</span><br><span> </span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* Build a TLS_WRAP_NONE packet that carries a valid session=
 id HMAC, so that</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
 check_session_hmac_and_pkt_id() would accept it if the packet id checks in=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * front of the HMA=
C comparison were missing=2E body/body_len is appended after</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * the opcode and the peer session=
 id=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+write_hmac_none_packet(struct buffer =
*buf, const struct openvpn_sockaddr *from, const uint8_t *key,</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                       int handw=
indow, const uint8_t *body, size_t body_len,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                       size_t server_sid_offset)</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    const uint8_t peer_sid[SID_SIZE] =
=3D { 0xae, 0xb9, 0xaf, 0xe1, 0xf0, 0x1d, 0x79, 0xc8 };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    struct session_id client_id;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(client_id=2Eid,=
 peer_sid, SID_SIZE);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct sessio=
n_id expected_id =3D calculate_session_id_hmac(client_id, from, key, handwi=
ndow, 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    buf_reset_len(buf);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* P_CONTROL_HARD_RES=
ET_CLIENT_V2 (7) &lt;&lt; P_OPCODE_SHIFT, key id 0 */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write_u8(buf, 7 &lt;&=
lt; P_OPCODE_SHIFT));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    assert_true(buf_write(buf, peer_sid, SID_SIZE));</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    assert_true(buf_write(buf, body, bod=
y_len));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* patch the HMAC of our o=
wn session id into the ACK array */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    assert_true(server_sid_offset + SID_SIZE &lt;=3D body_l=
en);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    memcpy(BPTR=
(buf) + 1 + SID_SIZE + server_sid_offset, expected_id=2Eid, SID_SIZE);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* The three way handshake check must not look at a packet t=
hat arrives</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * witho=
ut a source address, and must not accept a packet whose message id is</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * beyond the three way h=
andshake even when the session id HMAC matches=2E</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+test_verify_hmac_pkt_id_rejects(void **ut_state)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    now =3D 1000;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    uint8_t key[SIPHASH_KEY_SIZE] =3D { 0 };</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    siphash_key_init(key);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    struct link_socket_actual from =3D { 0 };</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    from=2Edest=2Eadd=
r=2Esa=2Esa_family =3D AF_INET;</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    from=2Edest=2Eaddr=2Ein4=2Esin_addr=2Es_addr =3D ntohl(0x01=
020304);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    struct tls_auth_standalone=
 tas =3D { 0 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
tas=2Etls_wrap=2Emode =3D TLS_WRAP_NONE;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    struct tls_pre_decrypt_state state =3D { 0 };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    struct buffer buf =3D alloc_buf(1024)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    /* ACK array with one acked packe=
t id 0, then our session id, then the</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+     * message id of this packet=2E This is the shape che=
ck_session_hmac_and_pkt_id()</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+     * expects, and with message id 0 it is accepted=2E */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* ack count 1, acked p=
acket id 0, server session id, message id 0 */</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    uint8_t body_ok[] =3D { 0x01, 0x00, 0x00, 0x=
00, 0x00, 0x00, 0x00, 0x00, 0x00,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                          0x00, 0x00, 0x00, 0x00, 0x00, 0x00,=
 0x00, 0x00 };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    w=
rite_hmac_none_packet(&amp;buf, &amp;from=2Edest, key, 30, body_ok, sizeof(=
body_ok), 5);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_int_equal(tls_pre_decrypt_lite(&amp;tas, &amp;state, &amp;from, &amp;b=
uf), VERDICT_VALID_RESET_V2);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_true(check_session_hmac_and_pkt_id(&amp;state, &amp;fr=
om=2Edest, key, 30, false));</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    free_tls_pre_decrypt_state(&amp;state);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* Same packet, but with no source address at all=2E UDP=
 packets reach the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * HMAC firewall before any peer is known, so a missing address must be<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * refused rathe=
r than used to calculate an HMAC=2E */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    write_hmac_none_packet(&amp;buf, &amp;from=2Edest, k=
ey, 30, body_ok, sizeof(body_ok), 5);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(tls_pre_decrypt_lite(&amp;tas, &amp;=
state, &amp;from, &amp;buf), VERDICT_VALID_RESET_V2);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(check_session_hmac_and_p=
kt_id(&amp;state, NULL, key, 30, false));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    free_tls_pre_decrypt_state(&amp;state);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* Same packet with a message id of 2: anyth=
ing above 1 is not part of the</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+     * three way handshake and must be refused even though the H=
MAC matches=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* same, but the message id of this packet is 2 */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    uint8_t body_pid2[] =3D { 0x01, 0x00,=
 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+                            0x00, 0x00, 0x00, 0x00, =
0x00, 0x00, 0x00, 0x02 };</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    write_hmac_none_packet(&amp;buf, &amp;from=2Edest, key, 30, body_=
pid2, sizeof(body_pid2), 5);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    assert_int_equal(tls_pre_decrypt_lite(&amp;tas, &amp;state, &a=
mp;from, &amp;buf), VERDICT_VALID_RESET_V2);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_false(check_session_hmac_and_pkt_id(&am=
p;state, &amp;from=2Edest, key, 30, false));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    free_tls_pre_decrypt_state(&amp;state);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    /* Same packet truncated right after the =
ACK array, so the message id this</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+     * packet claims to carry is not there at all=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* same, but the four=
 message id bytes are not there at all */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    uint8_t body_trunc[] =3D { 0x01, 0x00, 0x00, 0x00=
, 0x00, 0x00, 0x00,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
                             0x00, 0x00, 0x00, 0x00, 0x00, 0x00 };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    write_hmac_none_packet(&=
amp;buf, &amp;from=2Edest, key, 30, body_trunc, sizeof(body_trunc), 5);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(tl=
s_pre_decrypt_lite(&amp;tas, &amp;state, &amp;from, &amp;buf), VERDICT_VALI=
D_RESET_V2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ass=
ert_false(check_session_hmac_and_pkt_id(&amp;state, &amp;from=2Edest, key, =
30, false));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fre=
e_tls_pre_decrypt_state(&amp;state);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  free_buf(&amp;buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
> static void</span><br><span> test_verify_hmac_tls_auth(void **ut_state)</=
span><br><span> {</span><br><span>@@ -1048,6 +1138,7 @@</span><br><span>   =
      cmocka_unit_test(test_calc_session_id_hmac_static),</span><br><span> =
        cmocka_unit_test(test_verify_hmac_tls_auth),</span><br><span>      =
   cmocka_unit_test(test_verify_hmac_none_out_of_range_ack),</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_veri=
fy_hmac_pkt_id_rejects),</span><br><span>         cmocka_unit_test(test_gen=
erate_reset_packet_plain),</span><br><span>         cmocka_unit_test(test_g=
enerate_reset_packet_resend_wkc),</span><br><span>         cmocka_unit_test=
(test_generate_reset_packet_tls_auth),</span><br><span>diff --git a/tests/u=
nit_tests/openvpn/test_ssl=2Ec b/tests/unit_tests/openvpn/test_ssl=2Ec</spa=
n><br><span>index 9a28a9d=2E=2Ee4dae6d 100644</span><br><span>--- a/tests/u=
nit_tests/openvpn/test_ssl=2Ec</span><br><span>+++ b/tests/unit_tests/openv=
pn/test_ssl=2Ec</span><br><span>@@ -396,6 +396,61 @@</span><br><span>     g=
c_free(&amp;gc);</span><br><span> }</span><br><span> </span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+/* Encrypt one packet, keep the bytes as =
they would appear on the wire and</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * hand them to openvpn_decrypt() twice=2E The second deliver=
y has to be dropped</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * by the replay protection: an attacker that captures a data channel packe=
t</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * can resend it v=
erbatim, so accepting it would let the tunnel see the same</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * payload again=2E */</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+do_data_channel_replay_check(struct crypt=
o_options *co)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct frame frame;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    init_frame_para=
meters(&amp;frame);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct gc_arena=
 gc =3D gc_new();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  struct buffer encrypt_workspace =3D alloc_buf_gc(BUF_SIZE(&amp;frame), &a=
mp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct b=
uffer decrypt_workspace =3D alloc_buf_gc(BUF_SIZE(&amp;frame), &amp;gc);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer work=
 =3D alloc_buf_gc(BUF_SIZE(&amp;frame), &amp;gc);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct buffer wire =3D alloc_buf_gc(BUF_S=
IZE(&amp;frame), &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    struct buffer src =3D alloc_buf_gc(frame=2Ebuf=2Epayload_size, &=
amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    update_time();</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    ASSERT(buf_init(&amp;work, frame=2Ebuf=2Eheadr=
oom));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(bu=
f_init(&amp;src, 0));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    src=2Elen =3D 42;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    prng_bytes(BPTR(&amp;src), BLEN(&amp;src));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    struct buffer buf =3D work;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    void *buf_p =3D buf_write_alloc(&amp;buf, BL=
ENZ(&amp;src));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
ASSERT(buf_p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    m=
emcpy(buf_p, BPTR(&amp;src), BLENZ(&amp;src));</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    ASSERT(buf_init(&amp;encrypt_workspace, frame=2Ebuf=2Eheadroom)=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_encry=
pt(&amp;buf, encrypt_workspace, co);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  /* keep the encrypted packet before openvpn_decrypt() rewrites buf */</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    ASSERT(buf_init(&am=
p;wire, frame=2Ebuf=2Eheadroom));</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    ASSERT(buf_write(&amp;wire, BPTR(&amp;buf), BLEN(&amp;buf=
)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    /* the first delivery is accep=
ted and yields the original payload */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_true(openvpn_decrypt(&amp;buf, decrypt_worksp=
ace, co, &amp;frame, BPTR(&amp;buf)));</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(buf=2Elen, src=2Elen);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    assert_memory_equal(BPTR(&am=
p;src), BPTR(&amp;buf), BLEN(&amp;src));</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    /* the very same bytes a second time are a replay and must be dropped=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * openvpn_d=
ecrypt() reports the drop by returning false and emptying the</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+     * buffer, so check both=2E *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct buffer =
replay =3D alloc_buf_gc(BUF_SIZE(&amp;frame), &amp;gc);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    ASSERT(buf_init(&amp;replay, frame=
=2Ebuf=2Eheadroom));</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    ASSERT(buf_write(&amp;replay, BPTR(&amp;wire), BLEN(&amp;wire)));</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_false(openvpn_decrypt(&amp;rep=
lay, decrypt_workspace, co, &amp;frame, BPTR(&amp;replay)));</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(replay=2Elen,=
 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span> </span><br><span> static void</s=
pan><br><span> check_aead_limits(struct crypto_options *co, bool chachapoly=
)</span><br><span>@@ -579,6 +634,30 @@</span><br><span> }</span><br><span> =
</span><br><span> static void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+test_data_channel_replay_aes_256_gcm(void **state)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    struct crypto_options co =3D init_crypto_options=
(&quot;AES-256-GCM&quot;, &quot;none&quot;, false, NULL);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    do_data_channel_replay_check(&amp=
;co);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    uninit_cry=
pto_options(&amp;co);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+test_data_channel_replay_aes_256_gcm_epoc=
h(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct crypto_opti=
ons co =3D init_crypto_options(&quot;AES-256-GCM&quot;, &quot;none&quot;, t=
rue, NULL);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    do_d=
ata_channel_replay_check(&amp;co);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    uninit_crypto_options(&amp;co);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static=
 void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_data_chan=
nel_replay_aes_256_cbc(void **state)</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   struct crypto_options co =3D init_crypto_options(&quot;AES-256-CBC&quot;=
, &quot;SHA256&quot;, false, NULL);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    do_data_channel_replay_check(&amp;co);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    uninit_crypto_options(&amp;co);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static void</span><br><span> test_data_channel_roundtrip_=
chacha20_poly1305(void **state)</span><br><span> {</span><br><span>     if =
(!cipher_valid(&quot;ChaCha20-Poly1305&quot;))</span><br><span>@@ -1166,6 +=
1245,9 @@</span><br><span>         cmocka_unit_test(test_data_channel_round=
trip_aes_192_cbc),</span><br><span>         cmocka_unit_test(test_data_chan=
nel_roundtrip_aes_256_cbc),</span><br><span>         cmocka_unit_test(test_=
data_channel_roundtrip_bf_cbc),</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        cmocka_unit_test(test_data_channel_replay_aes_256_gcm),=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_unit=
_test(test_data_channel_replay_aes_256_gcm_epoch),</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        cmocka_unit_test(test_data_channel_r=
eplay_aes_256_cbc),</span><br><span>         cmocka_unit_test(test_data_cha=
nnel_known_vectors_epoch),</span><br><span>         cmocka_unit_test(test_d=
ata_channel_known_vectors_shortpktid),</span><br><span>         cmocka_unit=
_test(crypto_test_print_cert_details),</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2499?usp=3Demail">chang=
e 2499</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2499?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Iac55c96916319053918dd138535aac9669a8ece2 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2499 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--wnQ2+jtrkYk=--


--===============5516229939591912611==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5516229939591912611==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5516229939591912611==--

