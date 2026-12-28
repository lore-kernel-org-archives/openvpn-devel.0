Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3225C606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DMmsanAf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UBU1aBpO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Vsx3oNlp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aQ6GqgtJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=sdJmyVALS77aLoakQC1hTOxUwBeTYyjoaTAIYpJfT2o=; b=DMmsanAfdZG3/49+qSTG+UHtV2
	PpPPOorWokHplrYpROGqfGNDz2xGf3fyipvDh44ulggJUv2BzSR6w+RjUhQi0JAQTXa3kw61+Q4HQ
	grR6uRfI1tw/X/xKYhWZIjrXME0lAlbd0+ZDGa2L4GWquZkxRUnA2rux6CdOECZFMMsU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiJv3-000000005cu-33yE;
	Mon, 28 Dec 2026 23:14:21 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiJv2-000000005co-0iXJ
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 23:14:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Tvh2ASsl+7fgdQZCHvAGkRaKoOrEa9mEJEoEe2BlE2U=; b=UBU1aBpO7OPGrbyVSmBtCI0zGa
 92R2YH08yZ7tjgFLZdqs5piV2ZG7vFjae50ViSexR4DZV3rupttMLB1RASLcn7r3CqqNV91yyZynl
 V6owFr5lmMBG15ytnSl1fFckQDC7xmOv2CBzSDY82W+FD7n/S8POVN6tB2PdifpbYdws=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Tvh2ASsl+7fgdQZCHvAGkRaKoOrEa9mEJEoEe2BlE2U=; b=Vsx3oNlpA8V+zLyjOdDOJRjfp2
 2IV732jzY+ZCH2hSUaD/k/YKrYqCaY2c/6sX2dyW+Gr+3FLycwhf3ys7ZUKh1Unl+eQhEsjdbMbfk
 d1aqHt/fd1OAslQEswjhVWpfzsroJlOgqXeu7eLWhOduPfuIhmQA352l7M2JFQXas3xU=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiJv0-000000007dG-1INq for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 23:14:20 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bf3936422aso8564595e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 15:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798499652; x=1799104452; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Tvh2ASsl+7fgdQZCHvAGkRaKoOrEa9mEJEoEe2BlE2U=;
 b=aQ6GqgtJcSBdZRbd3OPtv5+mJhFZBeN71u9tsUWqWmNxZHEqR/DIjGu4XWZN655iHC
 3ffeuejORIyc52FWmwGzl6FfGCg5J7IKzE1YWXFNDVMaF1JWu1RbRetbunEK6VOrYUQs
 7EI2cPlOqPD+McwmmP2ZF140dkPEesL1qkh0WIEikuB5MO2xb8ZsMZvjifur6RBlO3le
 i7Byjw9+IvUD+IJ1Pvifyr8KIkvziQ+GZaWhFIQrWpTrq86sthll/a+Csh09r1XMplxc
 w7nMGuH3+feKEaoJvkt7UwaA8qwdzzGQ+K380dHpZ5RxuyOH7l/uglK1OzlyZAMxww4W
 R2aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798499652; x=1799104452;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tvh2ASsl+7fgdQZCHvAGkRaKoOrEa9mEJEoEe2BlE2U=;
 b=wD3uVs5hhgc0DgLDl3HMoGpkeIiLVZddU8uli17Tuxe8IwzKNRzQIOXhHk03uO9vo7
 peT+MzyaT0ZEBrBht+Z0lqsdVRfEfkJFsv/684CEUJcR3rV83M4/WGjlWWf9Hz+Dt3vW
 yJsJgkIhwD8ysx4iQEw0N1aSvN/+eDP63NEOGkezukA5TuGVOrpTq2lV0E3EFg66+Kcn
 qkNyd2l1SqfP6GLk2ialHjg1RAxJbDP4nkdpON95DN427TF0cgasHGfik3ooTUXhA36t
 R6kn8KIIl+cdSnaEWqe1dGZuG3D0X0N9sSEmoHxPS2kxFqcPN6lEB3J5N/Pxv2EsuA36
 nNSw==
X-Gm-Message-State: AB4q+uFtZvHbUHPMZp6Faa3VSsEmo9vm5SsoGyWd1BqyoU8HmhFpKHbr
 qwQpfQQJfrhsEaCUoYt+HG2fAKc48Y1ojHP6ew/5gy3eD4a4py6IubjxVYB8dyfBOD4xOoHYuKQ
 6A2hNAFE/Elb4+Mp2NWQSRfun+LJapOwwIIirrArNk26BsnHI+wwzvYinFZWsHd6OJ2v4WLnEPX
 rXEvgUeA==
X-Gm-Gg: AZFdTZfDu4ShR+Tuq4Kn47pgaZ39eylO5X4YHKD9dmg61OIqrYlseMVGK5SZqEWuExh
 DkwVNaTIiPFl8LQo/0aFDoRvhlpRfx9H6tOmHT4UJiCGG5A0bG/OT0egTNg/aaT2HoksOhOG0YZ
 i6k4vn5+HeuIZdeFeCl7NycoHBXPe5SeeoXOhfJ7J30Jdpub8TTcUU3l6Vg260bC0afgm22LOL+
 XAgNJ9OZYpUN7nEKpXMRBcvICHYY03V+DUmT/eqgdAsCO0+NZiMMz/LRGy7ul2YczHJBNeaSPCU
 U5ioYYD/9ePYh+Y0VIRgrLVmtNvIHPMfHWvBeTD7YCZXBfrPyt0tPRShYBrSrd9jMi0EERzGLKv
 93U/LZcP7LYNH3u8dahxwo5gUvJbqO8ozRvDqfDznfPYhzC8tL89av63TGvOSnYn8CCcCwMuyXQ
 hdq+7atyJ6MPggKmQDac9yefXNGNHZiPXj5//7mAH3V/tEDXtnR8qpVPmxQJCf7tg5BpScmnUfI
 2sF1WoXsZipiLOU8Abqy9+y3lsEhaQVEZytgi1wxs1A389GXa493GtvIsr20tFxDKbZ4Z+ITsCs
 KBhl1Ezz8BF+bReLzvAGucIFYrFq0hNJQDjKZaN6A+A+RiF0szUYEk12BkSAz5UVC4rfKN8lBNa
 uO4J98M+oFWBma0tlVf/3W3G7a2SDX2DqYSqufZY4CSCYDCPdj3YQZsrcZhavQBr8C/7qjjxuiP
 Jjwikgjkzo9uCmvzG0XoLBuzsU0tWzwAaUR7ezAw==
X-Received: by 2002:a05:600c:4f50:b0:4bd:93ff:caad with SMTP id
 5b1f17b1804b1-4bdcf8f01b0mr315771695e9.33.1798499651500; 
 Mon, 28 Dec 2026 15:14:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm855367955e9.3.2026.12.28.15.14.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 15:14:11 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 23:14:10 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie146a4a8ffd34d0c5c1441a120d126e2dd45a75f
X-Gerrit-Change-Number: 2500
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2500?usp=email>
X-Gerrit-Commit: e4c485c1f2ee27f911f82533310071928c9da054
References: <gerrit.1798499649000.Ie146a4a8ffd34d0c5c1441a120d126e2dd45a75f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NDk5NjQ5MDAwLkllMTQ2YTRhOGZmZDM0ZDBjNWMxNDQxYTEyMGQxMjZlMmRkNDVhNzVmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6e42771c21da6c61cbf10b164688960f11bf7cf4-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiJv0-000000007dG-1INq
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tests: cover the
 base64 error paths the suite never reached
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
Content-Type: multipart/mixed; boundary="===============7840241496624868584=="
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7840241496624868584==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Xw26CnHcgqI="; charset=UTF-8

--Xw26CnHcgqI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2500?usp=3Demail

to review the following change=2E
=


Change subject: tests: cover the base64 error paths the suite never reach=
ed
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tests: cov=
er the base64 error paths the suite never reached

The unit test suite deco=
des base64 constantly - auth tokens, tls-crypt-v2
metadata, management inte=
rface payloads - but a branch coverage run over the
whole suite shows that =
not one of the error paths in base64=2Ec has ever been
taken=2E  Every reje=
ction is evaluated, hundreds or thousands of times, and
never fires:

  bas=
e64=2Ec:53   negative input length in openvpn_base64_encode()
             =
   (46 evaluations, 0 rejections)
  base64=2Ec:58   encoded form would not =
fit into the int return value
                (46 evaluations, 0 rejections=
)
  base64=2Ec:123  a group that ends before its fourth character
         =
       (1207 evaluations, 0 rejections)
  base64=2Ec:134  a payload charact=
er after the padding has started
                (4822 evaluations, 0 rejec=
tions)
  base64=2Ec:141  a character outside the alphabet
                (=
4822 evaluations, 0 rejections)
  base64=2Ec:148  more padding than a group=
 can carry
                (1207 evaluations, 0 rejections)
  base64=2Ec:17=
5  token_decode() reported an error
                (1207 evaluations, 0 re=
jections)
  base64=2Ec:179  output buffer full before the first byte of a g=
roup
  base64=2Ec:186  output buffer full before the second byte
  base64=
=2Ec:194  output buffer full before the third byte
                (1207, 1=
207 and 1201 evaluations, 0 rejections)

The three output buffer guards are=
 the ones that matter most: they are all
that stands between a caller's fix=
ed size buffer and a longer base64 string,
and verify_auth_token() hands th=
e decoder a password that came off the wire=2E

Two further branch outcomes=
 had never been taken=2E  Both conditions are
evaluated 916 times, but only=
 ever one way, because no input the suite
encodes has a length that leaves =
a remainder of one: the second '=3D' of a
group was never written (base64=
=2Ec:92) and the loop never ran out of input
after its first byte (base64=
=2Ec:73)=2E

Add tests for all of them, in the test driver that already bui=
lds base64=2Ec=2E
No production code is changed=2E

  test_auth_token=2Ec  =
base64_test_encode_rejects
                     base64_test_encode_padding
=
                     base64_test_decode_rejects_malformed
                 =
    base64_test_decode_rejects_short_output

The output buffer tests fill t=
he buffer with a filler byte and check, after
each rejection, that every by=
te the decoder was not allowed to reach still
holds it - a guard that retur=
ns -1 after writing past the end would be no
guard at all=2E

Each test was=
 checked against a deliberately broken build=2E  Removing one
rejection sta=
tement at a time makes exactly one of the new tests fail for
eight of the t=
en=2E  The remaining two are backed by the check that follows
them, so remo=
ving either on its own cannot be observed from outside:
openvpn_base64_enco=
de() with a negative length is caught by the INT_MAX check
even without the=
 first one, and with both removed the length reaches malloc()
as a request =
for 0x5555555555555558 bytes; a group that ends early is caught
by the alph=
abet lookup even without its own check=2E  The new tests still pin
the docu=
mented return value for both=2E

One limitation is worth noting rather than=
 fixing here: the check at
base64=2Ec:58 compares a size_t against INT_MAX =
after computing
"(size_t)size * 4 / 3", so where size_t is no wider than in=
t that
multiplication wraps first and the check cannot fire=2E  The test th=
erefore
only asserts it on targets where size_t is wider=2E

Branch coverag=
e of base64=2Ec rises from 70=2E31 to 96=2E88 per cent and line
coverage fr=
om 72=2E59 to 97=2E78 per cent; the two branches still uncovered are
the ma=
lloc() failure and the "!token[0]" sub-condition, which the loop
condition =
in openvpn_base64_decode() makes unreachable=2E  make check stays at
17/17 =
passing with no new compiler or clang-format diagnostics=2E

This change wa=
s prepared with AI assistance: I directed Claude Code to measure
the branch=
 coverage of the existing suite, to write the tests and to check
them again=
st mutated builds, and it ran all the builds and tests reported
above=2E

C=
hange-Id: Ie146a4a8ffd34d0c5c1441a120d126e2dd45a75f
Signed-off-by: Hansaem =
Wi <hansaemw@gmail=2Ecom>
Assisted-by: Claude Code:claude-opus-5
---
M test=
s/unit_tests/openvpn/test_auth_token=2Ec
1 file changed, 127 insertions(+),=
 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/00/2500/1

diff --git a/tests/unit_tests/openvpn/test_auth_token=
=2Ec b/tests/unit_tests/openvpn/test_auth_token=2Ec
index 3a3bfb4=2E=2E5d45=
5d9 100644
--- a/tests/unit_tests/openvpn/test_auth_token=2Ec
+++ b/tests/u=
nit_tests/openvpn/test_auth_token=2Ec
@@ -472,6 +472,129 @@
     assert_fal=
se(verify_auth_token(&ctx->up, &ctx->multi, ctx->session));
 }
 
+
+/*
+ * =
The tests below exercise the error paths of base64=2Ec=2E  verify_auth_toke=
n()
+ * hands the password the client sent straight to openvpn_base64_decod=
e(), so
+ * the auth token is the consumer of that decoder which is fed fro=
m the wire,
+ * and this test driver already builds base64=2Ec=2E
+ */
+
+s=
tatic void
+base64_test_encode_rejects(void **state)
+{
+    char *out =3D =
NULL;
+
+    /* A negative length is refused before anything is allocated *=
/
+    assert_int_equal(openvpn_base64_encode("x", -1, &out), -1);
+    ass=
ert_null(out);
+
+    /* An input whose encoded form would not fit into the=
 int return value is
+     * refused as well=2E  That check compares a size=
_t against INT_MAX, so it
+     * can only be reached where size_t is wider=
 than int: on an ILP32 target
+     * "(size_t)size * 4" wraps before the c=
omparison is made=2E */
+    if (sizeof(size_t) > sizeof(int))
+    {
+    =
    assert_int_equal(openvpn_base64_encode("x", INT_MAX, &out), -1);
+     =
   assert_null(out);
+    }
+}
+
+static void
+base64_test_decode_rejects_m=
alformed(void **state)
+{
+    uint8_t buf[16];
+    const int buf_len =3D =
(int)sizeof(buf);
+
+    /* A group that ends before its fourth character *=
/
+    assert_int_equal(openvpn_base64_decode("A", buf, buf_len), -1);
+   =
 assert_int_equal(openvpn_base64_decode("AB", buf, buf_len), -1);
+    asse=
rt_int_equal(openvpn_base64_decode("ABC", buf, buf_len), -1);
+
+    /* A p=
ayload character after the padding has started */
+    assert_int_equal(ope=
nvpn_base64_decode("A=3DA=3D", buf, buf_len), -1);
+
+    /* A character ou=
tside the alphabet=2E  The loop condition only looks at the
+     * first c=
haracter of each group, so the other three are caught by the
+     * lookup=
 in pos() instead=2E */
+    assert_int_equal(openvpn_base64_decode("A!BC",=
 buf, buf_len), -1);
+    assert_int_equal(openvpn_base64_decode("AB!C", bu=
f, buf_len), -1);
+    assert_int_equal(openvpn_base64_decode("ABC!", buf, =
buf_len), -1);
+
+    /* More padding than a group can carry */
+    assert=
_int_equal(openvpn_base64_decode("A=3D=3D=3D", buf, buf_len), -1);
+    ass=
ert_int_equal(openvpn_base64_decode("=3D=3D=3D=3D", buf, buf_len), -1);
+
+=
    /* The two well formed amounts of padding are accepted and shorten the
=
+     * group, so the rejections above are not rejecting every '=3D' */
+  =
  assert_int_equal(openvpn_base64_decode("AAAA", buf, buf_len), 3);
+    as=
sert_int_equal(openvpn_base64_decode("AAA=3D", buf, buf_len), 2);
+    asse=
rt_int_equal(openvpn_base64_decode("AA=3D=3D", buf, buf_len), 1);
+}
+
+sta=
tic void
+base64_test_decode_rejects_short_output(void **state)
+{
+    uin=
t8_t buf[4];
+
+    /* "AAAA" decodes to three bytes and each of the three =
writes is guarded
+     * on its own, so a shortage of one, two and three b=
ytes stops at a
+     * different guard=2E  Every byte the decoder must not=
 reach is checked to
+     * still hold the filler afterwards: a guard that=
 returns -1 after writing
+     * past the end would be no guard at all=2E =
*/
+    for (int size =3D 0; size < 3; size++)
+    {
+        memset(buf, =
0xa5, sizeof(buf));
+
+        assert_int_equal(openvpn_base64_decode("AAAA=
", buf, size), -1);
+
+        for (int i =3D size; i < (int)sizeof(buf); i=
++)
+        {
+            assert_int_equal(buf[i], 0xa5);
+        }
+   =
 }
+
+    /* Three bytes are enough for one group but not for two */
+    m=
emset(buf, 0xa5, sizeof(buf));
+    assert_int_equal(openvpn_base64_decode(=
"AAAA", buf, 3), 3);
+    assert_int_equal(buf[3], 0xa5);
+    assert_int_e=
qual(openvpn_base64_decode("AAAAAAAA", buf, 3), -1);
+    assert_int_equal(=
buf[3], 0xa5);
+
+    /* A negative size switches the bounds check off, whi=
ch is what
+     * parse_auth_challenge() relies on after sizing the buffer=
 itself */
+    assert_int_equal(openvpn_base64_decode("AAAA", buf, -1), 3)=
;
+}
+
+static void
+base64_test_encode_padding(void **state)
+{
+    stati=
c const char data[] =3D { 'a', 'b', 'c' };
+    static const char *const ex=
pected[] =3D { "", "YQ=3D=3D", "YWI=3D", "YWJj" };
+
+    /* Every length t=
he suite encodes leaves a remainder of zero or two when
+     * divided by =
three, so the branch that writes the second '=3D' of a group
+     * had ne=
ver been taken=2E  Walk all three remainders and decode each result
+     *=
 back into the input=2E */
+    for (int size =3D 0; size <=3D 3; size++)
+=
    {
+        char *out =3D NULL;
+        assert_int_equal(openvpn_base64=
_encode(data, size, &out),
+                         (int)strlen(expected[s=
ize]));
+        assert_non_null(out);
+        assert_string_equal(out, ex=
pected[size]);
+
+        uint8_t back[4];
+        memset(back, 0, sizeof(=
back));
+        assert_int_equal(openvpn_base64_decode(out, back, (int)siz=
eof(back)), size);
+        if (size > 0)
+        {
+            assert_me=
mory_equal(back, data, (size_t)size);
+        }
+        free(out);
+    }=

+}
+
 int
 main(void)
 {
@@ -487,6 +610,10 @@
         cmocka_unit_test_se=
tup_teardown(auth_token_test_timeout, setup, teardown),
         cmocka_uni=
t_test_setup_teardown(auth_token_test_session_mismatch, setup, teardown),
 =
        cmocka_unit_test(auth_token_test_is_auth_token),
+        cmocka_un=
it_test(base64_test_encode_rejects),
+        cmocka_unit_test(base64_test_=
encode_padding),
+        cmocka_unit_test(base64_test_decode_rejects_malfo=
rmed),
+        cmocka_unit_test(base64_test_decode_rejects_short_output),
=
     };
 
     return cmocka_run_group_tests_name("auth-token tests", tests=
, NULL, NULL);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2500?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: n=
ewchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ie=
146a4a8ffd34d0c5c1441a120d126e2dd45a75f
Gerrit-Change-Number: 2500
Gerrit-P=
atchSet: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>

--Xw26CnHcgqI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2500?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">tests: cover the base64 error paths the suite never reached<br><b=
r>The unit test suite decodes base64 constantly - auth tokens, tls-crypt-v2=
<br>metadata, management interface payloads - but a branch coverage run ove=
r the<br>whole suite shows that not one of the error paths in base64=2Ec ha=
s ever been<br>taken=2E  Every rejection is evaluated, hundreds or thousand=
s of times, and<br>never fires:<br><br>  base64=2Ec:53   negative input len=
gth in openvpn_base64_encode()<br>                (46 evaluations, 0 reject=
ions)<br>  base64=2Ec:58   encoded form would not fit into the int return v=
alue<br>                (46 evaluations, 0 rejections)<br>  base64=2Ec:123 =
 a group that ends before its fourth character<br>                (1207 eva=
luations, 0 rejections)<br>  base64=2Ec:134  a payload character after the =
padding has started<br>                (4822 evaluations, 0 rejections)<br>=
  base64=2Ec:141  a character outside the alphabet<br>                (4822=
 evaluations, 0 rejections)<br>  base64=2Ec:148  more padding than a group =
can carry<br>                (1207 evaluations, 0 rejections)<br>  base64=
=2Ec:175  token_decode() reported an error<br>                (1207 evaluat=
ions, 0 rejections)<br>  base64=2Ec:179  output buffer full before the firs=
t byte of a group<br>  base64=2Ec:186  output buffer full before the second=
 byte<br>  base64=2Ec:194  output buffer full before the third byte<br>    =
            (1207, 1207 and 1201 evaluations, 0 rejections)<br><br>The thre=
e output buffer guards are the ones that matter most: they are all<br>that =
stands between a caller&#39;s fixed size buffer and a longer base64 string,=
<br>and verify_auth_token() hands the decoder a password that came off the =
wire=2E<br><br>Two further branch outcomes had never been taken=2E  Both co=
nditions are<br>evaluated 916 times, but only ever one way, because no inpu=
t the suite<br>encodes has a length that leaves a remainder of one: the sec=
ond &#39;=3D&#39; of a<br>group was never written (base64=2Ec:92) and the l=
oop never ran out of input<br>after its first byte (base64=2Ec:73)=2E<br><b=
r>Add tests for all of them, in the test driver that already builds base64=
=2Ec=2E<br>No production code is changed=2E<br><br>  test_auth_token=2Ec  b=
ase64_test_encode_rejects<br>                     base64_test_encode_paddin=
g<br>                     base64_test_decode_rejects_malformed<br>         =
            base64_test_decode_rejects_short_output<br><br>The output buffe=
r tests fill the buffer with a filler byte and check, after<br>each rejecti=
on, that every byte the decoder was not allowed to reach still<br>holds it =
- a guard that returns -1 after writing past the end would be no<br>guard a=
t all=2E<br><br>Each test was checked against a deliberately broken build=
=2E  Removing one<br>rejection statement at a time makes exactly one of the=
 new tests fail for<br>eight of the ten=2E  The remaining two are backed by=
 the check that follows<br>them, so removing either on its own cannot be ob=
served from outside:<br>openvpn_base64_encode() with a negative length is c=
aught by the INT_MAX check<br>even without the first one, and with both rem=
oved the length reaches malloc()<br>as a request for 0x5555555555555558 byt=
es; a group that ends early is caught<br>by the alphabet lookup even withou=
t its own check=2E  The new tests still pin<br>the documented return value =
for both=2E<br><br>One limitation is worth noting rather than fixing here: =
the check at<br>base64=2Ec:58 compares a size_t against INT_MAX after compu=
ting<br>&quot;(size_t)size * 4 / 3&quot;, so where size_t is no wider than =
int that<br>multiplication wraps first and the check cannot fire=2E  The te=
st therefore<br>only asserts it on targets where size_t is wider=2E<br><br>=
Branch coverage of base64=2Ec rises from 70=2E31 to 96=2E88 per cent and li=
ne<br>coverage from 72=2E59 to 97=2E78 per cent; the two branches still unc=
overed are<br>the malloc() failure and the &quot;!token[0]&quot; sub-condit=
ion, which the loop<br>condition in openvpn_base64_decode() makes unreachab=
le=2E  make check stays at<br>17/17 passing with no new compiler or clang-f=
ormat diagnostics=2E<br><br>This change was prepared with AI assistance: I =
directed Claude Code to measure<br>the branch coverage of the existing suit=
e, to write the tests and to check<br>them against mutated builds, and it r=
an all the builds and tests reported<br>above=2E<br><br>Change-Id: Ie146a4a=
8ffd34d0c5c1441a120d126e2dd45a75f<br>Signed-off-by: Hansaem Wi &lt;hansaemw=
@gmail=2Ecom&gt;<br>Assisted-by: Claude Code:claude-opus-5<br>---<br>M test=
s/unit_tests/openvpn/test_auth_token=2Ec<br>1 file changed, 127 insertions(=
+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/00/2500/1</pre><pre style=3D"font-famil=
y: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/tests/un=
it_tests/openvpn/test_auth_token=2Ec b/tests/unit_tests/openvpn/test_auth_t=
oken=2Ec</span><br><span>index 3a3bfb4=2E=2E5d455d9 100644</span><br><span>=
--- a/tests/unit_tests/openvpn/test_auth_token=2Ec</span><br><span>+++ b/te=
sts/unit_tests/openvpn/test_auth_token=2Ec</span><br><span>@@ -472,6 +472,1=
29 @@</span><br><span>     assert_false(verify_auth_token(&amp;ctx-&gt;up, =
&amp;ctx-&gt;multi, ctx-&gt;session));</span><br><span> }</span><br><span> =
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * The tests below exercise the error paths of base64=
=2Ec=2E  verify_auth_token()</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+ * hands the password the client sent straight to openvpn_base64_d=
ecode(), so</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * the a=
uth token is the consumer of that decoder which is fed from the wire,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * and this test driver a=
lready builds base64=2Ec=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+base64_test_encode_rejects(void **s=
tate)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    char *out =3D NULL;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    /* A negative length is refused before anyt=
hing is allocated */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    assert_int_equal(openvpn_base64_encode(&quot;x&quot;, -1, &amp;out), -=
1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_null(=
out);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    /* An input whose encoded for=
m would not fit into the int return value is</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+     * refused as well=2E  That check compares a s=
ize_t against INT_MAX, so it</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+     * can only be reached where size_t is wider than int: on an I=
LP32 target</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * &=
quot;(size_t)size * 4&quot; wraps before the comparison is made=2E */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (sizeof(size_t) &g=
t; sizeof(int))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_int=
_equal(openvpn_base64_encode(&quot;x&quot;, INT_MAX, &amp;out), -1);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_null(out);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+base=
64_test_decode_rejects_malformed(void **state)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    uint8_t buf[16];</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    const int buf_len =3D (int)sizeof(buf);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* A group that ends before its fourth character */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ope=
nvpn_base64_decode(&quot;A&quot;, buf, buf_len), -1);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64_decod=
e(&quot;AB&quot;, buf, buf_len), -1);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    assert_int_equal(openvpn_base64_decode(&quot;ABC&quot=
;, buf, buf_len), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* A payload=
 character after the padding has started */</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64_decode(&quot;A=
=3DA=3D&quot;, buf, buf_len), -1);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
/* A character outside the alphabet=2E  The loop condition only looks at th=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * first chara=
cter of each group, so the other three are caught by the</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+     * lookup in pos() instead=2E */</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(=
openvpn_base64_decode(&quot;A!BC&quot;, buf, buf_len), -1);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64=
_decode(&quot;AB!C&quot;, buf, buf_len), -1);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64_decode(&quot;=
ABC!&quot;, buf, buf_len), -1);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* =
More padding than a group can carry */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    assert_int_equal(openvpn_base64_decode(&quot;A=3D=3D=
=3D&quot;, buf, buf_len), -1);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    assert_int_equal(openvpn_base64_decode(&quot;=3D=3D=3D=3D&qu=
ot;, buf, buf_len), -1);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* The two=
 well formed amounts of padding are accepted and shorten the</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+     * group, so the rejections ab=
ove are not rejecting every &#39;=3D&#39; */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64_decode(&quot;A=
AAA&quot;, buf, buf_len), 3);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    assert_int_equal(openvpn_base64_decode(&quot;AAA=3D&quot;, bu=
f, buf_len), 2);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 assert_int_equal(openvpn_base64_decode(&quot;AA=3D=3D&quot;, buf, buf_len)=
, 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+base64_test_decode_rejects_short_output(void **state)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    uint8_t buf[4];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    /* &quot;AAAA&quot; decodes to three bytes and each of t=
he three writes is guarded</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+     * on its own, so a shortage of one, two and three bytes stops a=
t a</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * different=
 guard=2E  Every byte the decoder must not reach is checked to</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+     * still hold the filler aft=
erwards: a guard that returns -1 after writing</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+     * past the end would be no guard at all=2E =
*/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    for (int size=
 =3D 0; size &lt; 3; size++)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   memset(buf, 0xa5, sizeof(buf));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    assert_int_equal(openvpn_base64_decode(&quot;AAAA&quot;, buf, size), -1=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D size; i &lt; =
(int)sizeof(buf); i++)</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     assert_int_equal(buf[i], 0xa5);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    /* Three bytes are eno=
ugh for one group but not for two */</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    memset(buf, 0xa5, sizeof(buf));</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64_decod=
e(&quot;AAAA&quot;, buf, 3), 3);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_int_equal(buf[3], 0xa5);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64_decode(&qu=
ot;AAAAAAAA&quot;, buf, 3), -1);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    assert_int_equal(buf[3], 0xa5);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    /* A negative size switches the bounds check off, which is wh=
at</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     * parse_auth=
_challenge() relies on after sizing the buffer itself */</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(openvpn_base64_de=
code(&quot;AAAA&quot;, buf, -1), 3);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+base64_test_encode_padding(v=
oid **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    static const char dat=
a[] =3D { &#39;a&#39;, &#39;b&#39;, &#39;c&#39; };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    static const char *const expected[] =3D =
{ &quot;&quot;, &quot;YQ=3D=3D&quot;, &quot;YWI=3D&quot;, &quot;YWJj&quot; =
};</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* Every length the suite encode=
s leaves a remainder of zero or two when</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     * divided by three, so the branch that writes the=
 second &#39;=3D&#39; of a group</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+     * had never been taken=2E  Walk all three remainders and =
decode each result</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
    * back into the input=2E */</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    for (int size =3D 0; size &lt;=3D 3; size++)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        char *out =3D NULL;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        assert_int_equal(openvpn_base64_=
encode(data, size, &amp;out),</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                         (int)strlen(expected[size]));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        assert_non_null(out);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_strin=
g_equal(out, expected[size]);</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        u=
int8_t back[4];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    memset(back, 0, sizeof(back));</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        assert_int_equal(openvpn_base64_decode(out, back, (i=
nt)sizeof(back)), size);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (size &gt; 0)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            assert_memory_equal(back, data, (size_t)size);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        free(out);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</sp=
an><br><span> int</span><br><span> main(void)</span><br><span> {</span><br>=
<span>@@ -487,6 +610,10 @@</span><br><span>         cmocka_unit_test_setup_=
teardown(auth_token_test_timeout, setup, teardown),</span><br><span>       =
  cmocka_unit_test_setup_teardown(auth_token_test_session_mismatch, setup, =
teardown),</span><br><span>         cmocka_unit_test(auth_token_test_is_aut=
h_token),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cm=
ocka_unit_test(base64_test_encode_rejects),</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        cmocka_unit_test(base64_test_encode_padding=
),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        cmocka_un=
it_test(base64_test_decode_rejects_malformed),</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        cmocka_unit_test(base64_test_decode_reje=
cts_short_output),</span><br><span>     };</span><br><span> </span><br><spa=
n>     return cmocka_run_group_tests_name(&quot;auth-token tests&quot;, tes=
ts, NULL, NULL);</span><br></pre><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2500?usp=3Demail">change 2500</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2500?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie146a4a8ffd34d=
0c5c1441a120d126e2dd45a75f </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2500 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div=
>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--Xw26CnHcgqI=--


--===============7840241496624868584==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7840241496624868584==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7840241496624868584==--

