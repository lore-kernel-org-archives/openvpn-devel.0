Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9F0606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UKeCmvgd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R4tEBzVA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DZAmigtp;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COjgAdDY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:From:MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=+a8QUVlpjNZGlCvpas6ZXdyL3YSx3tbxqW2EMpbTPxw=; b=UKeCmvgdnCMTQITfbunKhdt/wt
	Ad7BwhCTZNl7Jc7z+ovQnBmH8Viz+Zo10F08e8O/iSJgn29+LyJ5Fh/PURhxbIbFx9evtcNy8Jhrb
	Yea8CHdOF2tHWruKeR0+FObRaeKVkVqh5hjhECM6bXuKo3oCzedkeKqan3SeZvU0gR9Y=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgmZ2-000000000lS-2KHQ;
	Thu, 24 Dec 2026 17:25:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jhanglim@gmail.com>) id 1xgmZ0-000000000lM-3Ww3
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 17:25:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N6NjPNsF55vegJkajshw0Vs0wwGQqpSW3YgeJCSXwYs=; b=R4tEBzVAqgwCwOpTCH+cVMPjhN
 uhIfXSJIamuqvqQP2j7KxKpj7CLbzGmtjqyKj61vHMAsaR5kU+3FUoS3AVMFopTiGPlQ3Hu9zQBuF
 4W1ZWW1WlqsT/cEsqjE8wULTYAZ2xFaWr2q/AwcgTc+uiLAbfN7Wr1uAobaeKMBvNNrE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N6NjPNsF55vegJkajshw0Vs0wwGQqpSW3YgeJCSXwYs=; b=DZAmigtp6dX0KJc4/hRmLuuFtb
 CO/yu9L0Y5LaL5gaoUEa4DM8bVTupoO/brFzv1rqLSHsv3roJt5Rfbu09eX6/wNYVF7Z7/9T8c8Ck
 0Jyz+/XSZLWCHonlBZtj4HhaiSwKxoY9CX6ccDAeEmuGFXFbS22tgxCIgBZcv2QjUsAE=;
Received: from mail-oo1-f45.google.com ([209.85.161.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgmZ0-0000000032D-1XD9 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 17:25:14 +0000
Received: by mail-oo1-f45.google.com with SMTP id
 006d021491bc7-72fdbc0d8f7so1636215eaf.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 09:25:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798133108; cv=none;
 d=google.com; s=arc-20260327;
 b=MLhkEmDlUeC6ThWLGuB50Dtp8s8C1ORIeeqK63pEn73HdJiMNASf+Xwu0G7jytBCep
 zW7xLKySGVmaJ5E5Hlr1/SmhTmGfHoAy025JtGA7jvJBKcY7j8FczKyfgY8bRzFMgYCh
 5EUjIhhi1O0VEWO3tQ/FDslLxjNt26ZwyQmPma3/0fSns6EWgkODFcyawvmQPfLcnEQU
 s3BxNvYMHHs5MsNk5ONiY3p7XpjZ2A0+cVpGw6Ly0xpNQhoUjfx1EwB0Jgcc//8tmb27
 jVpRO7axPwCsctAcfKYAVMSvTPrTOOMH46yYHJ8nPuqKP1fGg6dADvbRqIc0LgC5ri8z
 Gafg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=N6NjPNsF55vegJkajshw0Vs0wwGQqpSW3YgeJCSXwYs=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=mlNZAV3bpI4vYxzbLXvRZx9ftbuK6lz8Egytbzi+kKxZc865QYotZAEYGUT2M1NwbC
 imuuyysp6Iy+0AhdbI6ZrgDAhtZ27ik4d6/xtKapXHvuh871tnlNrQOL/FssHU12k/qM
 xrGLpNGStY1joRT/aR8i/uSwwRPRMCaIdebrdeiCY8XTajVpJnAa7BCwG+zzn+PM7GoM
 8rmtDq8/gUXgnbFLlETSX0yMfQQVd4BmipgDAD4mPdoueA8TzSQ/0tt+UX0wGYOhj47a
 GAXQyExqWU0d08PPLm0vtGLlgUXbsbwxaSwtdQaXLBAsobUkyQCHFqANyhHjyqGCK9X3
 XuNQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798133108; x=1798737908; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=N6NjPNsF55vegJkajshw0Vs0wwGQqpSW3YgeJCSXwYs=;
 b=COjgAdDYOxN7AyEmf6FMpdRUVppjUG2GudDJUABv8lQcB4/3tQRtyVOhXeuXKRnTS/
 wXVzmDa3Vk3KzPbZTRhJ+HpJi3JCz/Qv5peHEJu4M7MpCC1A/v6PaQ4QdEV7slX78R2E
 kQx6L3B/RmTej6WaOH+sGM4tKFwVefOqd1QFRISLTH/d2odac3eTtNhHlDVJe2RAxfJK
 E9xzUOttap7lc6V/dzxlpk16UE/J0swbjiObjxhLs6rkuEUHGTeCW1STWYhc5UXB4Eq4
 Up1FrikfJsTGCs13rhBAzJhom723swQ+ffd8NjBp5YWR807kEF2X1MOQOgoeOUKinqhE
 otpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798133108; x=1798737908;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N6NjPNsF55vegJkajshw0Vs0wwGQqpSW3YgeJCSXwYs=;
 b=Rr88rDpC9/0KkqV65vaE7PYdatP0rG6GRZjD+gws6jS5FO++3rQ8CXCHu8eU9qtnjf
 4fttbznUxLAWpifxnOp4gOqIm5+w4xE97ziDiiRMU8VuVoDC8sv6uxIKWlhH9yeT4NFu
 6+HQyPCobl/K2E5kkTuzrJEfyyvBXjGpLiwHuWlkR2XwLB8YZg8/rjawebgslB1r+VaG
 CRPnU5fAuNh7XRPmgRcaxo5pXwF+91CI+bsWXrqVWk7ui1VMXaT0z3JoEcEn5Hmj5c+7
 czPyY5eZGn5hWRZg0RTs9QsiORCBh3AYC2vxkp/0bTi/M1KqHUm8nBs2TP6QWXDGKsxA
 GAIw==
X-Gm-Message-State: AB4q+uFJ8tUkYTZUVp6d/g8EGTaLrfo15ALi6Oa147LlQVcjCsXCoClv
 KS0cGq9/VfpanDXHbLgJQ/48elKWeaYK8WrhK+1BSvm4h/Uc/3bPce+rJm3a7gIqe3hckQTgtpC
 wT5PVMeFHcNeba10QTZJF/K9bzzPbMTLXAmhFVVM=
X-Gm-Gg: AZFdTZfsrGTicejtctlri1ZtmfC+S046z0gwqGf3QKrax6fRcvar3CbOMv47bE5//EA
 vFN94yOYLdjjfaITOLo0OGw5BFQ2Lr5SLJYAHnXyA9jmR4Y2GuHVhucTvbVNdKIcwk1OIntSJTn
 093sZWjNfB9cV5LjtlYLlNsSDPjS6MA/pYKMcoqKUc7Q88r4irsjycY6CFoBAqvblKIQD26kUt+
 jcYZXAqe9itnUxxuUPz06DbR/nzEvVbKa5vYBfEkjIRPGvlBbxmxrkQJsIgeqBrCXIgEXI+qRBT
 ZUbVp3HsTVXrhZfi3X49Mzz/2/mk43IFl4LUIXaVy979jbN9w3iXv3oTKPsuJ6H8TQK9+3/IzJN
 F1Jjhm6K5WIbgsfTrUHdW/m3tVXe5aBSGwVVEBCXMCFX0uzW4Tp7HTGbiK6VEMZILLpFa0/4zBT
 QrkJqqX5mA3wteLLBrzKqlwh7T8O1iI66NxJPR9RQ=
X-Received: by 2002:a05:6820:f014:b0:732:2911:9747 with SMTP id
 006d021491bc7-73ac78c34e0mr8265200eaf.64.1798133108540; Thu, 24 Dec 2026
 09:25:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Seok Woo Jang <jhanglim@gmail.com>
Date: Fri, 25 Dec 2026 02:24:57 +0900
X-Gm-Features: Aa3M54pMgxVhxRL53gjXSOXLs6cAGPqf2GRKTHcPfscrGTFKpFFckpBaw9jt4Pw
Message-ID: <CAKRwtW--epiJ2Hn2gQD2m0cW6mwTe3gu9XORLatbsEPBT1uVcg@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="000000000000319ee60663647d13"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgmZ0-0000000032D-1XD9
Subject: [Openvpn-devel] [PATCH release/2.6] ntlm: clear the NTLMv2 response
 buffer and fix its length check
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000319ee60663647d13
Content-Type: text/plain; charset="UTF-8"

Hello,

I reported this issue to security@openvpn.net and was asked to send
the patch through the normal process.

This patch is for release/2.6. A second mail has the same change for
release/2.7. NTLM support was removed in master, so there is no
patch for master.

The patch is attached as a git format-patch file, because my mail
client wraps long lines. Its commit message is:

ntlm: clear the NTLMv2 response buffer and fix its length check

ntlm_phase_3() builds the NTLMv2 response in ntlmv2_response[256],
which has no initial value. Only the first 128 bytes of the blob
(offsets 16 to 143 of the array) are cleared. The blob that is sent
is 0x20 + tib_len bytes long, and after the target information block
only one more byte is written. So for a target information block of
97 to 207 bytes, up to three bytes of uninitialised stack memory go
into the NTLMv2 response that is sent to the HTTP proxy.

The proxy (or someone performing MITM on the plaintext pre-TLS proxy
connection) chooses that length. By changing it between the
connection attempts of a client, it can read offsets 144 to 254 of
the array, up to three bytes per attempt.

The length check also uses 0x1c where the response has 0x20 bytes
besides the target information block. For a block of 209 to 211
bytes, gen_hmac_md5() reads 1 to 3 bytes past the end of the array.
For 208 to 211 the length of the response (256 to 259) does not fit
into the one length byte that add_security_buffer() writes, so a
truncated response is sent.

Initialise the whole array, and use the real length of the response
in the check. The longest target information block that is accepted
is now 207 bytes. 208 to 211, which gave a truncated response
before, are refused.

The uninitialised bytes came with commit 62d14fcf ("NTLM: increase
size of phase 2 response we can handle"), which made the array 256
bytes and left the memset at 128.

This is only needed in release/2.7 and release/2.6. NTLM support
was removed in master.

Assisted-by: Claude Code:claude-mythos-5-2
Signed-off-by: Seokwoo Jang <jhanglim@gmail.com>

Tested on the tip of release/2.6 (a8ec2667) with clang 18 on Linux
aarch64. With a test proxy, the last three bytes of the NTLMv2
response are zero for a target information block of 97 to 207 bytes,
and 208 to 212 are refused. "make check" passes for the unit tests,
t_lpback and t_cltsrv.

Regards,
Seokwoo Jang

--000000000000319ee60663647d13
Content-Type: application/octet-stream; 
	name="0001-ntlm-clear-the-NTLMv2-response-buffer-and-fix-its-le.patch"
Content-Disposition: attachment; 
	filename="0001-ntlm-clear-the-NTLMv2-response-buffer-and-fix-its-le.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my1u0e4g0>
X-Attachment-Id: f_my1u0e4g0

RnJvbSBjYzE0OTIwYmU5MmVkYjdlNzFlZDVjZTZlYzEwMzJlZWRlOGM3Nzk3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTZW9rd29vIEphbmcgPGpoYW5nbGltQGdtYWlsLmNvbT4KRGF0
ZTogRnJpLCAyNSBEZWMgMjAyNiAwMTo1Mjo1MiArMDkwMApTdWJqZWN0OiBbUEFUQ0ggcmVsZWFz
ZS8yLjZdIG50bG06IGNsZWFyIHRoZSBOVExNdjIgcmVzcG9uc2UgYnVmZmVyIGFuZCBmaXgKIGl0
cyBsZW5ndGggY2hlY2sKCm50bG1fcGhhc2VfMygpIGJ1aWxkcyB0aGUgTlRMTXYyIHJlc3BvbnNl
IGluIG50bG12Ml9yZXNwb25zZVsyNTZdLAp3aGljaCBoYXMgbm8gaW5pdGlhbCB2YWx1ZS4gIE9u
bHkgdGhlIGZpcnN0IDEyOCBieXRlcyBvZiB0aGUgYmxvYgoob2Zmc2V0cyAxNiB0byAxNDMgb2Yg
dGhlIGFycmF5KSBhcmUgY2xlYXJlZC4gIFRoZSBibG9iIHRoYXQgaXMgc2VudAppcyAweDIwICsg
dGliX2xlbiBieXRlcyBsb25nLCBhbmQgYWZ0ZXIgdGhlIHRhcmdldCBpbmZvcm1hdGlvbiBibG9j
awpvbmx5IG9uZSBtb3JlIGJ5dGUgaXMgd3JpdHRlbi4gIFNvIGZvciBhIHRhcmdldCBpbmZvcm1h
dGlvbiBibG9jayBvZgo5NyB0byAyMDcgYnl0ZXMsIHVwIHRvIHRocmVlIGJ5dGVzIG9mIHVuaW5p
dGlhbGlzZWQgc3RhY2sgbWVtb3J5IGdvCmludG8gdGhlIE5UTE12MiByZXNwb25zZSB0aGF0IGlz
IHNlbnQgdG8gdGhlIEhUVFAgcHJveHkuCgpUaGUgcHJveHkgKG9yIHNvbWVvbmUgcGVyZm9ybWlu
ZyBNSVRNIG9uIHRoZSBwbGFpbnRleHQgcHJlLVRMUyBwcm94eQpjb25uZWN0aW9uKSBjaG9vc2Vz
IHRoYXQgbGVuZ3RoLiAgQnkgY2hhbmdpbmcgaXQgYmV0d2VlbiB0aGUKY29ubmVjdGlvbiBhdHRl
bXB0cyBvZiBhIGNsaWVudCwgaXQgY2FuIHJlYWQgb2Zmc2V0cyAxNDQgdG8gMjU0IG9mCnRoZSBh
cnJheSwgdXAgdG8gdGhyZWUgYnl0ZXMgcGVyIGF0dGVtcHQuCgpUaGUgbGVuZ3RoIGNoZWNrIGFs
c28gdXNlcyAweDFjIHdoZXJlIHRoZSByZXNwb25zZSBoYXMgMHgyMCBieXRlcwpiZXNpZGVzIHRo
ZSB0YXJnZXQgaW5mb3JtYXRpb24gYmxvY2suICBGb3IgYSBibG9jayBvZiAyMDkgdG8gMjExCmJ5
dGVzLCBnZW5faG1hY19tZDUoKSByZWFkcyAxIHRvIDMgYnl0ZXMgcGFzdCB0aGUgZW5kIG9mIHRo
ZSBhcnJheS4KRm9yIDIwOCB0byAyMTEgdGhlIGxlbmd0aCBvZiB0aGUgcmVzcG9uc2UgKDI1NiB0
byAyNTkpIGRvZXMgbm90IGZpdAppbnRvIHRoZSBvbmUgbGVuZ3RoIGJ5dGUgdGhhdCBhZGRfc2Vj
dXJpdHlfYnVmZmVyKCkgd3JpdGVzLCBzbyBhCnRydW5jYXRlZCByZXNwb25zZSBpcyBzZW50LgoK
SW5pdGlhbGlzZSB0aGUgd2hvbGUgYXJyYXksIGFuZCB1c2UgdGhlIHJlYWwgbGVuZ3RoIG9mIHRo
ZSByZXNwb25zZQppbiB0aGUgY2hlY2suICBUaGUgbG9uZ2VzdCB0YXJnZXQgaW5mb3JtYXRpb24g
YmxvY2sgdGhhdCBpcyBhY2NlcHRlZAppcyBub3cgMjA3IGJ5dGVzLiAgMjA4IHRvIDIxMSwgd2hp
Y2ggZ2F2ZSBhIHRydW5jYXRlZCByZXNwb25zZQpiZWZvcmUsIGFyZSByZWZ1c2VkLgoKVGhlIHVu
aW5pdGlhbGlzZWQgYnl0ZXMgY2FtZSB3aXRoIGNvbW1pdCA2MmQxNGZjZiAoIk5UTE06IGluY3Jl
YXNlCnNpemUgb2YgcGhhc2UgMiByZXNwb25zZSB3ZSBjYW4gaGFuZGxlIiksIHdoaWNoIG1hZGUg
dGhlIGFycmF5IDI1NgpieXRlcyBhbmQgbGVmdCB0aGUgbWVtc2V0IGF0IDEyOC4KClRoaXMgaXMg
b25seSBuZWVkZWQgaW4gcmVsZWFzZS8yLjcgYW5kIHJlbGVhc2UvMi42LiAgTlRMTSBzdXBwb3J0
CndhcyByZW1vdmVkIGluIG1hc3Rlci4KCkFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1ZGUt
bXl0aG9zLTUtMgpTaWduZWQtb2ZmLWJ5OiBTZW9rd29vIEphbmcgPGpoYW5nbGltQGdtYWlsLmNv
bT4KLS0tCgpOb3RlczoKICAgIFNhbWUgY2hhbmdlIGFzIHRoZSBwYXRjaCBmb3IgcmVsZWFzZS8y
LjcsIHdoaWNoIGRvZXMgbm90IGFwcGx5IHRvCiAgICByZWxlYXNlLzIuNiBiZWNhdXNlIHRoZSBj
b2RlIGlzIGluZGVudGVkIGRpZmZlcmVudGx5IHRoZXJlLgoKIHNyYy9vcGVudnBuL250bG0uYyB8
IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9udGxtLmMgYi9zcmMvb3BlbnZwbi9udGxtLmMKaW5k
ZXggYzc0ODQ0MTIuLjkzNmMzOGFhIDEwMDY0NAotLS0gYS9zcmMvb3BlbnZwbi9udGxtLmMKKysr
IGIvc3JjL29wZW52cG4vbnRsbS5jCkBAIC0yMTgsNyArMjE4LDcgQEAgbnRsbV9waGFzZV8zKGNv
bnN0IHN0cnVjdCBodHRwX3Byb3h5X2luZm8gKnAsIGNvbnN0IGNoYXIgKnBoYXNlXzIsCiAgICAg
dWludDhfdCBjaGFsbGVuZ2VbOF0sIG50bG1fcmVzcG9uc2VbMjRdOwogICAgIGludCBpLCByZXRf
dmFsOwogCi0gICAgdWludDhfdCBudGxtdjJfcmVzcG9uc2VbMjU2XTsKKyAgICB1aW50OF90IG50
bG12Ml9yZXNwb25zZVsyNTZdID0geyAwIH07CiAgICAgY2hhciB1c2VyZG9tYWluX3VbMjU2XTsg
ICAgIC8qIGZvciB1cHBlcmNhc2UgdW5pY29kZSB1c2VybmFtZSBhbmQgZG9tYWluICovCiAgICAg
Y2hhciB1c2VyZG9tYWluWzEyOF07ICAgICAgIC8qIHRoZSBzYW1lIGFzIHByZXZpb3VzIGJ1dCBh
c2NpaSAqLwogICAgIHVpbnQ4X3QgbnRsbXYyX2hhc2hbTUQ1X0RJR0VTVF9MRU5HVEhdOwpAQCAt
MzMzLDcgKzMzMyw3IEBAIG50bG1fcGhhc2VfMyhjb25zdCBzdHJ1Y3QgaHR0cF9wcm94eV9pbmZv
ICpwLCBjb25zdCBjaGFyICpwaGFzZV8yLAogICAgICAgICBpZiAoKGZsYWdzICYgMHgwMDgwMDAw
MCkgPT0gMHgwMDgwMDAwMCkKICAgICAgICAgewogICAgICAgICAgICAgdGliX2xlbiA9IGJ1ZjJb
MHgyOF07ICAgICAgICAgICAgLyogR2V0IFRhcmdldCBJbmZvcm1hdGlvbiBibG9jayBzaXplICov
Ci0gICAgICAgICAgICBpZiAodGliX2xlbiArIDB4MWMgKyAxNiA+PSBzaXplb2YobnRsbXYyX3Jl
c3BvbnNlKSkKKyAgICAgICAgICAgIGlmICh0aWJfbGVuICsgMHgyMCArIDE2ID49IHNpemVvZihu
dGxtdjJfcmVzcG9uc2UpKQogICAgICAgICAgICAgewogICAgICAgICAgICAgICAgIG1zZyhNX1dB
Uk4sICJOVExNOiB0YXJnZXQgaW5mb3JtYXRpb24gYnVmZmVyIHRvbyBsb25nIGZvciByZXNwb25z
ZSAobGVuPSVkKSIsIHRpYl9sZW4pOwogICAgICAgICAgICAgICAgIHJldHVybiBOVUxMOwotLSAK
Mi41Mi4wCgo=
--000000000000319ee60663647d13
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--000000000000319ee60663647d13
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--000000000000319ee60663647d13--

