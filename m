Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCE0606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 27 Dec 2026 15:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=U053Or0e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Upci+0yL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MX7mQBF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yiZeRTh61nsH9UnSFHekwcWkexWLWYJ1bYM64MI98wE=; b=U053Or0e3J+TuM
	SxrgvOpXD+yKw/h0e2c4F2jv1qPkbKrc8Qqe37NXnxaPt+fp58rYbFJwwpCh/s25AFYal0nGDH1di
	oG27p/5vQ4pY+5zWaV6LIvRvR5Ilwf62MQ/xJJ8ZwANNyS/o9j/A/mEWdIRatR1mf8ZPjYT7y0J9C
	q54=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhqVN-000000001Qh-091L;
	Sun, 27 Dec 2026 15:49:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gert@blue4.greenie.muc.de>)
 id 1xhqVL-000000001QV-3SBL for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 15:49:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6LZgomzixiEDGgmgXMvaEE4/W6YxKWTdvRmb36qtv74=; b=Upci+0yLdhkejKq8i7p3ryOBSA
 ifArooTSZ4N09NoQTUrcsunCWxNL+0VzAs4FJDgBwoU7YQUvyathKfroK9JAB5R2XGTsZ2CIrbf8Z
 A3v8Z1YVjZhBaUa7mmeAKLlKqNI2OCZQQ9UqTMXr1pytFpUJvHmc92APR3tirJJDu0c4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6LZgomzixiEDGgmgXMvaEE4/W6YxKWTdvRmb36qtv74=; b=MX7mQBF2gjuD/18VM3ifF7oUZt
 ywXw5R9FuOgs4BTGH1EalpvcKXfxGBAPVaMt3WjIQQfSzrIYlNNRgbPEtlC6uK6jYKIcSQCEn6nUV
 U/3rzp2XUxqNfV5tNurFO5KvstxcuWr2iPwOOrUGFYHr95US/hkdoaIjA5bVgX8cOINQ=;
Received: from [193.149.48.129] (helo=blue.greenie.muc.de)
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xhqVK-000000007fb-2bpe for openvpn-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 15:49:51 +0000
Received: from blue.greenie.muc.de (localhost [127.0.0.1])
 by blue.greenie.muc.de (8.18.1/8.18.1) with ESMTP id 6BRFnhWE030911
 for <openvpn-devel@lists.sourceforge.net>; Sun, 27 Dec 2026 16:49:43 +0100
Received: (from gert@localhost)
 by blue.greenie.muc.de (8.18.2/8.18.1/Submit) id 6BRFnhJ8030910
 for openvpn-devel@lists.sourceforge.net; Sun, 27 Dec 2026 16:49:43 +0100
From: Gert Doering <gert@greenie.muc.de>
To: openvpn-devel@lists.sourceforge.net
Date: Sun, 27 Dec 2026 16:49:30 +0100
Message-ID: <20261227154943.30873-1-gert@greenie.muc.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xhqVK-000000007fb-2bpe
Subject: [Openvpn-devel] [PATCH v3] init: do not overflow the remote index
 with "remote SKIP n"
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogQ2FtaWxvIEFuZHLDqXMgTWVuZG96YSBQYXZhIDxjYW1pbG9tZW5kb3phLmRldkBvdXRs
b29rLmNvbT4KCldpdGggZm91ciByZW1vdGVzLCAicmVtb3RlIFNLSVAgMiIgYW5kIHRoZW4gInJl
bW90ZSBTS0lQIDIxNDc0ODM2NDciIG9uCnRoZSBtYW5hZ2VtZW50IGludGVyZmFjZSBjcmFzaCB0
aGUgY2xpZW50OiB0aGUgY291bnQgaXMgYWRkZWQgdG8gdGhlCmluZGV4IG9mIHRoZSBjdXJyZW50
IHJlbW90ZSwgdGhlIHN1bSBvdmVyZmxvd3MsIGFuZCB0aGUgY29ubmVjdGlvbiBsaXN0CmlzIHJl
YWQgb3V0c2lkZSBvZiBpdHMgYm91bmRzLiBUaGUgZG9jdW1lbnRhdGlvbiBnaXZlcyBubyB1cHBl
ciBsaW1pdApmb3IgdGhlIGNvdW50LgoKRG8gdGhlIHN1bSBpbiA2NCBiaXRzLiBBIGxhcmdlIGNv
dW50IHN0aWxsIHdyYXBzIGFyb3VuZCB0aGUgbGlzdCwgYW5kCnNtYWxsZXIgY291bnRzIGJlaGF2
ZSBhcyBiZWZvcmUuCgpUZXN0ZWQgd2l0aCBmb3VyIHJlbW90ZXMgYW5kIEFkZHJlc3NTYW5pdGl6
ZXIuICJtYWtlIGNoZWNrIiBnaXZlcyB0aGUKc2FtZSByZXN1bHRzIHdpdGggYW5kIHdpdGhvdXQg
dGhlIGNoYW5nZS4KCkFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1ZGUtb3B1cy01LTYKQ2hh
bmdlLUlkOiBJYWE0ZDgzZGUwYTE4YTg3MWMxODhmZDcxN2RkYjg4MjVmOGZkZDExOQpTaWduZWQt
b2ZmLWJ5OiBDYW1pbG8gQW5kcsOpcyBNZW5kb3phIFBhdmEgPGNhbWlsb21lbmRvemEuZGV2QG91
dGxvb2suY29tPgpBY2tlZC1ieTogU2VsdmEgTmFpciA8c2VsdmEubmFpckBnbWFpbC5jb20+Ckdl
cnJpdCBVUkw6IGh0dHBzOi8vZ2Vycml0Lm9wZW52cG4ubmV0L2Mvb3BlbnZwbi8rLzI0OTMKLS0t
CgpUaGlzIGNoYW5nZSB3YXMgcmV2aWV3ZWQgb24gR2Vycml0IGFuZCBhcHByb3ZlZCBieSBhdCBs
ZWFzdCBvbmUKZGV2ZWxvcGVyLiBJIHJlcXVlc3QgdG8gbWVyZ2UgaXQgdG8gbWFzdGVyLgoKR2Vy
cml0IFVSTDogaHR0cHM6Ly9nZXJyaXQub3BlbnZwbi5uZXQvYy9vcGVudnBuLysvMjQ5MwpUaGlz
IG1haWwgcmVmbGVjdHMgcmV2aXNpb24gMyBvZiB0aGlzIENoYW5nZS4KCkFja2VkLWJ5IGFjY29y
ZGluZyB0byBHZXJyaXQgKHJlZmxlY3RlZCBhYm92ZSk6ClNlbHZhIE5haXIgPHNlbHZhLm5haXJA
Z21haWwuY29tPgoKICAgICAgICAKZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL2luaXQuYyBiL3Ny
Yy9vcGVudnBuL2luaXQuYwppbmRleCBhMzkzY2NiLi40NDEzN2VjIDEwMDY0NAotLS0gYS9zcmMv
b3BlbnZwbi9pbml0LmMKKysrIGIvc3JjL29wZW52cG4vaW5pdC5jCkBAIC01NjYsMTYgKzU2Niwx
NyBAQAogICAgICAgICAgICAgICAgICAqLwogCiAgICAgICAgICAgICAgICAgYy0+b3B0aW9ucy51
bnN1Y2Nlc3NmdWxfYXR0ZW1wdHMgKz0gYWR2YW5jZV9jb3VudDsKLSAgICAgICAgICAgICAgICBs
LT5jdXJyZW50ICs9IGFkdmFuY2VfY291bnQ7CiAKLSAgICAgICAgICAgICAgICBpZiAobC0+Y3Vy
cmVudCA+PSBsLT5sZW4pCisgICAgICAgICAgICAgICAgLyogNjQgYml0cywgYmVjYXVzZSB0aGUg
Y291bnQgY2FuIGJlIGFzIGxhcmdlIGFzIElOVF9NQVggKi8KKyAgICAgICAgICAgICAgICBpbnQ2
NF90IG5leHQgPSAoaW50NjRfdClsLT5jdXJyZW50ICsgYWR2YW5jZV9jb3VudDsKKyAgICAgICAg
ICAgICAgICBpZiAobmV4dCA+PSBsLT5sZW4pCiAgICAgICAgICAgICAgICAgewotICAgICAgICAg
ICAgICAgICAgICBsLT5jdXJyZW50ICU9IGwtPmxlbjsKICAgICAgICAgICAgICAgICAgICAgaWYg
KCsrbl9jeWNsZXMgPj0gMikKICAgICAgICAgICAgICAgICAgICAgewogICAgICAgICAgICAgICAg
ICAgICAgICAgbXNnKE1fRkFUQUwsICJObyB1c2FibGUgY29ubmVjdGlvbiBwcm9maWxlcyBhcmUg
cHJlc2VudCIpOwogICAgICAgICAgICAgICAgICAgICB9CiAgICAgICAgICAgICAgICAgfQorICAg
ICAgICAgICAgICAgIGwtPmN1cnJlbnQgPSAoaW50KShuZXh0ICUgbC0+bGVuKTsKICAgICAgICAg
ICAgIH0KICAgICAgICAgfQogCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KT3BlbnZwbi1kZXZlbCBtYWlsaW5nIGxpc3QKT3BlbnZwbi1kZXZlbEBsaXN0
cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlz
dGluZm8vb3BlbnZwbi1kZXZlbAo=
