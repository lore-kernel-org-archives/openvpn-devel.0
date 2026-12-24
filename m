Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB76606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 24 Dec 2026 17:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FN63ik1b;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mZFXMocV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Qt/uZbqT;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgsFNwfB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:From:MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=wf42xorod6zxjGepo3KRrUPH4wB2/WuC/cYe0ZESEbI=; b=FN63ik1bdGOW3hMfxC8f5eZQb3
	XT6kqqHaXw+c5e29Ye6IZaifr5QM+xgLI5Bv7hBzWLFt8M9k4J8VA1k5Iby7ancddxhtQy1hKZdZm
	ySL1lWphlb+qQpUGWM9enT1iOUSF84arvoZ1FA6XuTUnVoymwIEy/i5KPF3WwIdPHMTQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgmXk-000000003b0-0onv;
	Thu, 24 Dec 2026 17:23:56 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jhanglim@gmail.com>) id 1xgmXY-000000003ao-1xks
 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 17:23:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:To:Subject:Message-ID:Date:From:
 MIME-Version:Sender:Reply-To:Cc:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wxkt/yGu0uhuX5MjpOCZ9o7GABtj+tl7ykJBOEQmBik=; b=mZFXMocVPTSaZRI7T97cmSNdXt
 ZxgcKD6e/rADEjCZkDoiKKPXzx4/WsEsNVeTVNRjHU/tXAVkcha0BzEv69b8muPtrC09JDQMKQbU0
 UtxdT+Y/y2cVNHxmww2LfyhGXF2F4aooS7idMpGQliAO79qA3S3WBpFyiRJ6cjPpDqeM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:To:Subject:Message-ID:Date:From:MIME-Version:Sender:Reply-To
 :Cc:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wxkt/yGu0uhuX5MjpOCZ9o7GABtj+tl7ykJBOEQmBik=; b=Qt/uZbqTmeKqtqXNHka7vskJep
 pSQjjhI3LIwD5c0ogHsBfTVUi74+YgTQTAV5X73puEQP/hvT/ghaqn/X6OSH73afp0JHA4o2E0lOU
 hr2MX/xEgvfA9V/krRTHd2L0urRr3QIrsRcJTAferDcX7cdM/zKtT3npNbMuU/VpqSzY=;
Received: from mail-oo1-f46.google.com ([209.85.161.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgmXX-000000002zi-37e4 for openvpn-devel@lists.sourceforge.net;
 Thu, 24 Dec 2026 17:23:44 +0000
Received: by mail-oo1-f46.google.com with SMTP id
 006d021491bc7-7206decfbc3so1617772eaf.2
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 09:23:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798133018; cv=none;
 d=google.com; s=arc-20260327;
 b=JRm76UqxpOuXj+QKn2AcXvsClAOiPNloqkZfJlpnX/bPylZuncfOHMZlPkGCi+i1ya
 gMpyZivMenqIdxO9X2KdqTKXFUJpeKLB9ogk4tEvf8IfsqPiu6ro00xzkVCAV3csj77m
 GQ5Imh4DQi5ilYNKFwPgFfuNL2v/7hfGDCbxrkbj7heqVNkmlXIwy5lNQYdhQ4o1R7so
 4RO+G1qboBk69Z0VgWpxVaNe3cE7MIdeSijxmcKKDqovAhySDSM+O9emKi0brL3WUOcy
 1cDyBbTiP8H8fyz+TLMj5qjGf7UVkzlingCO2AG3YEQEFDw/9jaV5CnEJt2wP4Jw7WhS
 eitw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=wxkt/yGu0uhuX5MjpOCZ9o7GABtj+tl7ykJBOEQmBik=;
 fh=4NbAC/LsuMLI0S0hprUlLSLCiHwg6SCAifhH718Jh0Q=;
 b=OkFl1aDKPgLE6km2iABPRXWwIJQQm2dPz3UcZgWdO8j3yD+Scg7BOX7Yu35WLGt7Vj
 Lr/486onnNVr+w1qls4oyfMGp22/M0k4M4NLcHQkfXwrm/DjA4/RI36BIXFPnAfUclXJ
 tfQnbdRadGYbEfh3d/+H+FJ7mS5d0vzk2O8cI+BRqQ/noKUbInJQLejrx8PnsQ2+qPyF
 rN1I8xnDzmWGmfPcjbVMzdSiu3nU35NjT/+E2qRonWo4IhfiZU+J++WiFxxgBeQ0gV8t
 soRy5pGDYGMJzXkrT//rEXo+6pFLTHpZxtAzMZPyzQR9DvXkYVc/+bB7G4Hcunkh4+6K
 arDg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798133018; x=1798737818; darn=lists.sourceforge.net;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wxkt/yGu0uhuX5MjpOCZ9o7GABtj+tl7ykJBOEQmBik=;
 b=dgsFNwfB/MMWBO6oClLdEllBMq2xUQaAyNL0kn7F4/wLXoCptbwbMFPwY5xWVNorJC
 sNbsiBLQFDJ3m3gfu+Bfuy98JKurONzlYMVDKLvmRbH6fH2uu50DYcEnLNVTIUh+HdpP
 Qu6fCpKrKwH8A05/Q6RyZUQdXrrj+FFpWMxmB06KY6X6g4Dl18AqYf+rogzgqiXod9Ky
 nw2Dv3rYt9ULmKRJbbRHF+qwS0bIizTLgg7HPLAxGDXR0UgDvIoeAaXg5esKz0Id9rm9
 qKuK9wVKOzpRFDh48W3yDVLtkhWk55PmzF5wjRzNNHkgDS2FnRXVF2t3whcyW9GUCCVV
 naMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798133018; x=1798737818;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wxkt/yGu0uhuX5MjpOCZ9o7GABtj+tl7ykJBOEQmBik=;
 b=Tp32oI/ns9V042pcQwvVuL+z4cepSfhktg1Rpi1VEzYLa/a018iLseGTlMKqUj6NNQ
 HIZ4j9fhGg/V6fILtZuJtdgNPM3LiKX4UERwq/OiDoh05ZbqUCg/HGH/roHK0xur4muF
 +HrKJspUeAuPMBOujNzTlx7zo4JSQJJQaNHbFDIyPunV+vYV7oTCNUIq4OdPQsFP2Fhp
 n41QB24XFV1J8y5uy6Hq7UOBywM6rL3D9DLT9gdv82NwD6FNrxuH2OUoTnAwn/qjT1PY
 xSBwsc1cJU58FbTRSW71R6i8ttQ2PVT6dNdzLSvbpXGPl7+KT2dO+9NE938ZZPlZFzmp
 HEZQ==
X-Gm-Message-State: AB4q+uGqO97ROxZJYQ6XI3IHNPjBQt5ueJiyIXWGwhA00mff6BW+Yd1J
 eVXgA9NP6V80fDDzc67nm1dDLRd2w3QoK3Gw53Uq1uQfgdbQregYv3N+vuWEGd+KaDSrZBhBAFw
 TAYsNNFgOIyVPRD9xJ5wAJ1+X9jQ1Pp4d5hf332E=
X-Gm-Gg: AZFdTZd0eZVJ84KsuOqR37P9eEbBAO7GCUXw83iBwZfY+TYIriGpi5RkRDxdlSqSM9f
 1aZ7PDfghyOmqJOqkDNOeUZDBt+ZIuh85AU3N9XjkYeMlaRq9KSOkVGKDbZtGVGMi+pPTtAW6Du
 Q31Nu8LEJrOt71sDojHe/lX36994+Ioduzns+EtVTRIVyDi7Vbhr5VTwlYHe3Khxwm3gr8B5R3i
 vgZepTb9pgkxCfETAEh5yuNtBIfS5QsBtU5hgQ15xDRBN/+7sDMKyOCbOKE7sT+24c7FcNBdB8S
 BZc6vSTCrf6gKI2aOfvGIVTKo3oGM8pQHZeaQDOORms5Q5PaAEuAEskL7MNIG0GBrsd40NFlefF
 9eBDE4K9Fk1sajSZj94+pWUNffhhdIFKtT9p9kvdpzj2O0cvgGt4OuJvq/Xnp2MKZyAzyJlIlD4
 XymdLIwUtA8KIXj/cLaoyilmpVow094QFT1dgxOwc7
X-Received: by 2002:a05:6820:2916:b0:70d:d3a7:24bd with SMTP id
 006d021491bc7-73ac5902c96mr6834210eaf.49.1798133017895; Thu, 24 Dec 2026
 09:23:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Seok Woo Jang <jhanglim@gmail.com>
Date: Fri, 25 Dec 2026 02:23:25 +0900
X-Gm-Features: Aa3M54pSTkHZr73fy1wbZbIAplOB382F3HogCmGQh_Q0YRb3d5lntWbfONhJo7w
Message-ID: <CAKRwtW9X=bGvmi_LRxd1d957jNfYG=W9avgSvNipkYiSm0MPvQ@mail.gmail.com>
To: openvpn-devel@lists.sourceforge.net
Content-Type: multipart/mixed; boundary="000000000000ca87510663647797"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgmXX-000000002zi-37e4
Subject: [Openvpn-devel] [PATCH release/2.7] ntlm: clear the NTLMv2 response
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

--000000000000ca87510663647797
Content-Type: text/plain; charset="UTF-8"

Hello,

I reported this issue to security@openvpn.net and was asked to send
the patch through the normal process.

This patch is for release/2.7. A second mail has the same change for
release/2.6. NTLM support was removed in master, so there is no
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

The uninitialised bytes came with commit 6e010d48 ("NTLM: increase
size of phase 2 response we can handle"), which made the array 256
bytes and left the memset at 128.

This is only needed in release/2.7 and release/2.6. NTLM support
was removed in master.

Assisted-by: Claude Code:claude-mythos-5-2
Signed-off-by: Seokwoo Jang <jhanglim@gmail.com>

Tested on the tip of release/2.7 (5606dcbf) with clang 18 on Linux
aarch64. With a test proxy, the last three bytes of the NTLMv2
response are zero for a target information block of 97 to 207 bytes,
and 208 to 212 are refused. "make check" passes for the unit tests,
t_lpback and t_cltsrv.

Regards,
Seokwoo Jang

--000000000000ca87510663647797
Content-Type: application/octet-stream; 
	name="0001-ntlm-clear-the-NTLMv2-response-buffer-and-fix-its-le.patch"
Content-Disposition: attachment; 
	filename="0001-ntlm-clear-the-NTLMv2-response-buffer-and-fix-its-le.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my1tyar60>
X-Attachment-Id: f_my1tyar60

RnJvbSA2NzM3M2EwMTA3NGM4NTNjYzk1NTMzN2YwYzU2Y2I0YWJiOTM0NDlkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTZW9rd29vIEphbmcgPGpoYW5nbGltQGdtYWlsLmNvbT4KRGF0
ZTogRnJpLCAyNSBEZWMgMjAyNiAwMTo1Mjo1MiArMDkwMApTdWJqZWN0OiBbUEFUQ0ggcmVsZWFz
ZS8yLjddIG50bG06IGNsZWFyIHRoZSBOVExNdjIgcmVzcG9uc2UgYnVmZmVyIGFuZCBmaXgKIGl0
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
aW5pdGlhbGlzZWQgYnl0ZXMgY2FtZSB3aXRoIGNvbW1pdCA2ZTAxMGQ0OCAoIk5UTE06IGluY3Jl
YXNlCnNpemUgb2YgcGhhc2UgMiByZXNwb25zZSB3ZSBjYW4gaGFuZGxlIiksIHdoaWNoIG1hZGUg
dGhlIGFycmF5IDI1NgpieXRlcyBhbmQgbGVmdCB0aGUgbWVtc2V0IGF0IDEyOC4KClRoaXMgaXMg
b25seSBuZWVkZWQgaW4gcmVsZWFzZS8yLjcgYW5kIHJlbGVhc2UvMi42LiAgTlRMTSBzdXBwb3J0
CndhcyByZW1vdmVkIGluIG1hc3Rlci4KCkFzc2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1ZGUt
bXl0aG9zLTUtMgpTaWduZWQtb2ZmLWJ5OiBTZW9rd29vIEphbmcgPGpoYW5nbGltQGdtYWlsLmNv
bT4KLS0tCiBzcmMvb3BlbnZwbi9udGxtLmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGlu
c2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvc3JjL29wZW52cG4vbnRs
bS5jIGIvc3JjL29wZW52cG4vbnRsbS5jCmluZGV4IDljNGVkZjk0Li42NmI1YjI5MSAxMDA2NDQK
LS0tIGEvc3JjL29wZW52cG4vbnRsbS5jCisrKyBiL3NyYy9vcGVudnBuL250bG0uYwpAQCAtMjA2
LDcgKzIwNiw3IEBAIG50bG1fcGhhc2VfMyhjb25zdCBzdHJ1Y3QgaHR0cF9wcm94eV9pbmZvICpw
LCBjb25zdCBjaGFyICpwaGFzZV8yLCBzdHJ1Y3QgZ2NfYXJlCiAgICAgdWludDhfdCBjaGFsbGVu
Z2VbOF07CiAgICAgaW50IGksIHJldF92YWw7CiAKLSAgICB1aW50OF90IG50bG12Ml9yZXNwb25z
ZVsyNTZdOworICAgIHVpbnQ4X3QgbnRsbXYyX3Jlc3BvbnNlWzI1Nl0gPSB7IDAgfTsKICAgICBj
aGFyIHVzZXJkb21haW5fdVsyNTZdOyAvKiBmb3IgdXBwZXJjYXNlIHVuaWNvZGUgdXNlcm5hbWUg
YW5kIGRvbWFpbiAqLwogICAgIGNoYXIgdXNlcmRvbWFpblsxMjhdOyAgIC8qIHRoZSBzYW1lIGFz
IHByZXZpb3VzIGJ1dCBhc2NpaSAqLwogICAgIHVpbnQ4X3QgbnRsbXYyX2hhc2hbTUQ1X0RJR0VT
VF9MRU5HVEhdOwpAQCAtMzE3LDcgKzMxNyw3IEBAIG50bG1fcGhhc2VfMyhjb25zdCBzdHJ1Y3Qg
aHR0cF9wcm94eV9pbmZvICpwLCBjb25zdCBjaGFyICpwaGFzZV8yLCBzdHJ1Y3QgZ2NfYXJlCiAg
ICAgaWYgKChmbGFncyAmIDB4MDA4MDAwMDApID09IDB4MDA4MDAwMDApCiAgICAgewogICAgICAg
ICB0aWJfbGVuID0gYnVmMlsweDI4XTsgLyogR2V0IFRhcmdldCBJbmZvcm1hdGlvbiBibG9jayBz
aXplICovCi0gICAgICAgIGlmICh0aWJfbGVuICsgMHgxYyArIDE2ID49IHNpemVvZihudGxtdjJf
cmVzcG9uc2UpKQorICAgICAgICBpZiAodGliX2xlbiArIDB4MjAgKyAxNiA+PSBzaXplb2YobnRs
bXYyX3Jlc3BvbnNlKSkKICAgICAgICAgewogICAgICAgICAgICAgbXNnKE1fV0FSTiwgIk5UTE06
IHRhcmdldCBpbmZvcm1hdGlvbiBidWZmZXIgdG9vIGxvbmcgZm9yIHJlc3BvbnNlIChsZW49JWQp
IiwgdGliX2xlbik7CiAgICAgICAgICAgICByZXR1cm4gTlVMTDsKLS0gCjIuNTIuMAoK
--000000000000ca87510663647797
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--000000000000ca87510663647797
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--000000000000ca87510663647797--

