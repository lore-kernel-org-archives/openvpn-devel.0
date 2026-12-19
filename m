Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997E2606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kv9yWTi6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NSeXI3N4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h3fcOUqo;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YWNt6rX/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T6zXEhIaucP11LrFyn8Nrw9RMaszhtDNIqgu18WPaiU=; b=kv9yWTi6RPBfYpQxZ1U2/w97wn
	bKvT4xZ3LVSdNUQ0hQ33Y2LpIrM81UHB8M19mMpVBH7zDbzM48kPYGU0kGwFGl1jjmp84ikex34I/
	xjkcp23sR9WfMKPO+xdA8DdimaZcdTXw/UJODCcOHvyTEi4oysD4NsEuBEwsEYAeX+eo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf2DB-00000000512-2KQg;
	Sat, 19 Dec 2026 21:43:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xf2DA-0000000050v-1SPj
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:43:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AOPlh8X1rAZU5+IRM1O5OzlP+cv5J5D9mMTdfvJotJw=; b=NSeXI3N4iEAN/0YRX0KYw83MfK
 Ga8/+dtlpspqZPhbe/Qnvkm76D+oAI0tirwUbZ9H+DO07/e7I1qB6OgVq4KPXrVFyEJ/oodf+nNx2
 MZ+oSjWAxgVxXizsX9oYlEfmqhQqrvSKb8cTuy4d5jFw8OPK7XiVziJX7iejJXGvL9jw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AOPlh8X1rAZU5+IRM1O5OzlP+cv5J5D9mMTdfvJotJw=; b=h3fcOUqoFMIxf9OC7BTOxJmwyM
 b1fYWRyJSjbmPfMqTWjVhw0SCLBAX9lEI1PVqwjT/BZbl8dC+nnRNHC2TOiCk5FQMFgXSCKhxkl/i
 Fr1loAAnOAeFMjrIqdTS5MN4/DplmH6MtpHIjLulKUIAnOs7n5W5LTdf82UYwwvN0GKo=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf2D9-000000007z7-0w8F for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 21:43:28 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ee4098b973so721252f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 13:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797716601; x=1798321401; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AOPlh8X1rAZU5+IRM1O5OzlP+cv5J5D9mMTdfvJotJw=;
 b=YWNt6rX/h2zMCz/FxP25nTVtGfwitluucA1WhfbQ+bN9zXIZ7Dwv+/BNg5+QVXYt6J
 4OkSo4eefZBAAhZLH1UR//z0DO3VbQFk0XGhvUgSOjQDQBzfnWZGJ9hQKMq3ndw1yw1w
 Av3NAWbYnB3JhFTQ4ZZSI9D7XsV4cTEC7eTx9CwhyLiJWmerwbs3lvPvSkXHdRQwMth6
 IddCJAvIayel0xOt/pjF3N2X8bPvhgO+PhHC6ajTZj1Y42FxChu4HKNM7lK8dHKYkdce
 FR5SXlydmy6SlePQn64lvq3ylFrvyHlvQHgb2WMfAVB2VhHaEllML+Uco8ng8EkrP6LN
 kD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716601; x=1798321401;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AOPlh8X1rAZU5+IRM1O5OzlP+cv5J5D9mMTdfvJotJw=;
 b=Zf1Mk5r8v/XiVbQJG4QlIwjpUJerZTAZUJ50nm+rnC/7f9meqdyBlhHH76x2mqZcYk
 cd4okV9pBhVkXdLSbiZ36vYxsiX4lWzwra9NvXVIHFafTLy8iF22BUuuTFk5mIH/AUz/
 uQUORpvbUSubWl1Tl5ZExgydRQNpXZN9CZYN7/9Oomymnt8CCyZap3gDukQAX3cS/UOP
 GoAlsMv8dw/NRAjF/0gQlKv/4JhUrWnlgM6eqyD8uhfrd9nrIKlQ0rf+VccUtQoYrUNZ
 r/WQ8TmYMz8mQNv2rLt0/PhP0q4rgjxA//YnW/HNn49Kmk/TnKTPvDhd01LJbCaimZMv
 107w==
X-Forwarded-Encrypted: i=1;
 AL+hErEG4ZjkKpvjnYdnxUbTdAsir/vl+yHop1vP5p3uwndubZRR8eLztAuwlPIDEaCUVk7YShz1Dp1vQPkpevN4@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFMuEkwcMI25i5kpoJ/amnw4uBN3gamw2EBcV9HnC2DHP/lZ1mC
 f6vlhBOmDmgGiy/5EOndyQiA3piNjITvw/brhPv1vsTzvCVQoHugxGMihwvkdgBfZsXcOm1xpaA
 XuDrTxMTMTSfaW+nbiqFjCk1xB2TKyu++CVQdcPQdpwY0wNgaSml0D03PDJKLfidBbHZy
X-Gm-Gg: AZFdTZe8VPmGj1Mw/IWiuokOgq71rjrZyvmda3MTwC8cjk1eZKLCXQ67WFpEsrjCCye
 3iBubK60iRQvpy8KBxCNT4aC/CMa/1DkoLpUTckXARItTY75cj5D3xGsZbjNGvc/evdmqk9W+/s
 6l+Zl2jxgnBJJb5GJfgkf6AyC/XRPh8mljCOyT+805ql/DeVOQhmOHdeOelXQPZtwZpnu1PRMy0
 3PvKoiLeu/eISjmXSGqNWWSFcfTXb420xRFWxe0XNyrZoKt5/+Hke4Rcu9jfDlOMHoytYlSd0Z4
 eru1cCogSYpWXHAvR2tnXeuP1dfTCRWL2ZZMkI5XQ5rEBpdD0UiDgZlY12lxOGZFZwx7VAGl11u
 7fgG+Pp8IpbatBdTFKYMtqgWEwzA1MN9cNLzY6EGYa+z9RhCsohu5rorOmB8fUw8X0EqDM3xwJr
 kmIpSKnYBVr0EjtTmgQ6wRuSEPznXZnQzBS5x2VZSSRzq0KJw+wb2cXZ16HE77iw+D/s4FAE5qm
 VTR1Q07agE7s1Zv2hNZPMJieArgysm9ozj3AeRX99vrgnjFEaMfBErJ7sgi+3BD2dG3WzxSabAg
 mQlvdaLtatW1bpObrT0VgmLF9DowBUGlLca29VMUGZxS2HNaA2Xrqrbj18ZR0WgoPK5cxVkYiQb
 BXQDFsJkSJATwIFCt5+xcjmli/nem3CieeerdaJdLlo29/3YE1SDjnaw4pmT9SNmwgVuWgghboS
 dXcN4uIcfomU7TVHRAX7InkNqFAYkwpTdxFFaAv9X85OyWVEmYzPrrpnmUDAo=
X-Received: by 2002:a05:6000:288d:b0:4e5:b38:b720 with SMTP id
 ffacd0b85a97d-4eef68d75f8mr4643480f8f.54.1797716600492; 
 Sat, 19 Dec 2026 13:43:20 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm2223328f8f.38.2026.12.19.13.43.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:43:20 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 21:43:18 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 12c104bae3f3f507b8e647566eb1535db4aa9f3c
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 21:43:18 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c1d9c27e60d68114231f36e0058f4f0f6cad5dc3-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xf2D9-000000007z7-0w8F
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4516494473032038489=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4516494473032038489==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="fd9Km/jf1E4="; charset=UTF-8

--fd9Km/jf1E4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review-1

(1=
 comment)

Patchset:

PS3: 
clang/asan builds fail running the password tes=
tdriver

```
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D12633=3D=
=3DERROR: LeakSanitizer: detected memory leaksDirect leak of 136 byte(s) in=
 1 object(s) allocated from:    #0 0x56d42b7b2be8  (/build/ubuntu-2604-clan=
g-factory--disable-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+=
0xdbbe8) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #1 0x56d42b=
7fe69c  (/build/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tes=
ts/openvpn/user_pass_testdriver+0x12769c) (BuildId: 77a8ae7e5aae80a50b9a115=
53a603078b6b0a77a)    #2 0x56d42b7fe56d  (/build/ubuntu-2604-clang-factory-=
-disable-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0x12756d) =
(BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #3 0x56d42b7f7588  (=
/build/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tests/openvp=
n/user_pass_testdriver+0x120588) (BuildId: 77a8ae7e5aae80a50b9a11553a603078=
b6b0a77a)    #4 0x56d42b7fd431  (/build/ubuntu-2604-clang-factory--disable-=
lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0x126431) (BuildId:=
 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #5 0x78152810c89f  (/usr/lib/=
x86_64-linux-gnu/libcmocka=2Eso=2E0+0x989f) (BuildId: 6e4788e709dd415741f13=
7bb28daa8c2676ef66a)    #6 0x78152810d6c7  (/usr/lib/x86_64-linux-gnu/libcm=
ocka=2Eso=2E0+0xa6c7) (BuildId: 6e4788e709dd415741f137bb28daa8c2676ef66a)  =
  #7 0x781527da3600  (/usr/lib/x86_64-linux-gnu/libc=2Eso=2E6+0x2a600) (Bui=
ldId: bafde70e5a4c09180547ce14c4440421e46a7a5c)    #8 0x781527da3717  (/usr=
/lib/x86_64-linux-gnu/libc=2Eso=2E6+0x2a717) (BuildId: bafde70e5a4c09180547=
ce14c4440421e46a7a5c)    #9 0x56d42b70d644  (/build/ubuntu-2604-clang-facto=
ry--disable-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0x36644=
) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)Indirect leak of 136 b=
yte(s) in 1 object(s) allocated from:    #0 0x56d42b7b2be8  (/build/ubuntu-=
2604-clang-factory--disable-lz4/build/tests/unit_tests/openvpn/user_pass_te=
stdriver+0xdbbe8) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #1=
 0x56d42b7fe69c  (/build/ubuntu-2604-clang-factory--disable-lz4/build/tests=
/unit_tests/openvpn/user_pass_testdriver+0x12769c) (BuildId: 77a8ae7e5aae80=
a50b9a11553a603078b6b0a77a)    #2 0x56d42b7fe56d  (/build/ubuntu-2604-clang=
-factory--disable-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0=
x12756d) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #3 0x56d42b=
7f7563  (/build/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tes=
ts/openvpn/user_pass_testdriver+0x120563) (BuildId: 77a8ae7e5aae80a50b9a115=
53a603078b6b0a77a)    #4 0x56d42b7fd431  (/build/ubuntu-2604-clang-factory-=
-disable-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0x126431) =
(BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #5 0x78152810c89f  (=
/usr/lib/x86_64-linux-gnu/libcmocka=2Eso=2E0+0x989f) (BuildId: 6e4788e709dd=
415741f137bb28daa8c2676ef66a)    #6 0x78152810d6c7  (/usr/lib/x86_64-linux-=
gnu/libcmocka=2Eso=2E0+0xa6c7) (BuildId: 6e4788e709dd415741f137bb28daa8c267=
6ef66a)    #7 0x781527da3600  (/usr/lib/x86_64-linux-gnu/libc=2Eso=2E6+0x2a=
600) (BuildId: bafde70e5a4c09180547ce14c4440421e46a7a5c)    #8 0x781527da37=
17  (/usr/lib/x86_64-linux-gnu/libc=2Eso=2E6+0x2a717) (BuildId: bafde70e5a4=
c09180547ce14c4440421e46a7a5c)    #9 0x56d42b70d644  (/build/ubuntu-2604-cl=
ang-factory--disable-lz4/build/tests/unit_tests/openvpn/user_pass_testdrive=
r+0x36644) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)SUMMARY: Addr=
essSanitizer: 272 byte(s) leaked in 2 allocation(s)=2EFAIL user_pass_testdr=
iver (exit status: 1)
```

haven't checked what is happening there, just co=
py-pasting the error



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2448?usp=3Demail
To unsubscribe, or for help writing mail filter=
s, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messag=
eType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Ge=
rrit-PatchSet: 3
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Rev=
iewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 =
Dec 2026 21:43:18 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--fd9Km/jf1E4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 3:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; paddin=
g: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?tab=
=3Dcomments&amp;usp=3Demail">Patch Set #3:</a> </p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">clang/asan builds fail =
running the password testdriver</p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">```<br>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D12633=3D=3DERROR: LeakSanitizer: detected memory leaks=
Direct leak of 136 byte(s) in 1 object(s) allocated from:    #0 0x56d42b7b2=
be8  (/build/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tests/=
openvpn/user_pass_testdriver+0xdbbe8) (BuildId: 77a8ae7e5aae80a50b9a11553a6=
03078b6b0a77a)    #1 0x56d42b7fe69c  (/build/ubuntu-2604-clang-factory--dis=
able-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0x12769c) (Bui=
ldId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #2 0x56d42b7fe56d  (/bui=
ld/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tests/openvpn/us=
er_pass_testdriver+0x12756d) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0=
a77a)    #3 0x56d42b7f7588  (/build/ubuntu-2604-clang-factory--disable-lz4/=
build/tests/unit_tests/openvpn/user_pass_testdriver+0x120588) (BuildId: 77a=
8ae7e5aae80a50b9a11553a603078b6b0a77a)    #4 0x56d42b7fd431  (/build/ubuntu=
-2604-clang-factory--disable-lz4/build/tests/unit_tests/openvpn/user_pass_t=
estdriver+0x126431) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    =
#5 0x78152810c89f  (/usr/lib/x86_64-linux-gnu/libcmocka=2Eso=2E0+0x989f) (B=
uildId: 6e4788e709dd415741f137bb28daa8c2676ef66a)    #6 0x78152810d6c7  (/u=
sr/lib/x86_64-linux-gnu/libcmocka=2Eso=2E0+0xa6c7) (BuildId: 6e4788e709dd41=
5741f137bb28daa8c2676ef66a)    #7 0x781527da3600  (/usr/lib/x86_64-linux-gn=
u/libc=2Eso=2E6+0x2a600) (BuildId: bafde70e5a4c09180547ce14c4440421e46a7a5c=
)    #8 0x781527da3717  (/usr/lib/x86_64-linux-gnu/libc=2Eso=2E6+0x2a717) (=
BuildId: bafde70e5a4c09180547ce14c4440421e46a7a5c)    #9 0x56d42b70d644  (/=
build/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tests/openvpn=
/user_pass_testdriver+0x36644) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6=
b0a77a)Indirect leak of 136 byte(s) in 1 object(s) allocated from:    #0 0x=
56d42b7b2be8  (/build/ubuntu-2604-clang-factory--disable-lz4/build/tests/un=
it_tests/openvpn/user_pass_testdriver+0xdbbe8) (BuildId: 77a8ae7e5aae80a50b=
9a11553a603078b6b0a77a)    #1 0x56d42b7fe69c  (/build/ubuntu-2604-clang-fac=
tory--disable-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0x127=
69c) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #2 0x56d42b7fe5=
6d  (/build/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tests/o=
penvpn/user_pass_testdriver+0x12756d) (BuildId: 77a8ae7e5aae80a50b9a11553a6=
03078b6b0a77a)    #3 0x56d42b7f7563  (/build/ubuntu-2604-clang-factory--dis=
able-lz4/build/tests/unit_tests/openvpn/user_pass_testdriver+0x120563) (Bui=
ldId: 77a8ae7e5aae80a50b9a11553a603078b6b0a77a)    #4 0x56d42b7fd431  (/bui=
ld/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_tests/openvpn/us=
er_pass_testdriver+0x126431) (BuildId: 77a8ae7e5aae80a50b9a11553a603078b6b0=
a77a)    #5 0x78152810c89f  (/usr/lib/x86_64-linux-gnu/libcmocka=2Eso=2E0+0=
x989f) (BuildId: 6e4788e709dd415741f137bb28daa8c2676ef66a)    #6 0x78152810=
d6c7  (/usr/lib/x86_64-linux-gnu/libcmocka=2Eso=2E0+0xa6c7) (BuildId: 6e478=
8e709dd415741f137bb28daa8c2676ef66a)    #7 0x781527da3600  (/usr/lib/x86_64=
-linux-gnu/libc=2Eso=2E6+0x2a600) (BuildId: bafde70e5a4c09180547ce14c444042=
1e46a7a5c)    #8 0x781527da3717  (/usr/lib/x86_64-linux-gnu/libc=2Eso=2E6+0=
x2a717) (BuildId: bafde70e5a4c09180547ce14c4440421e46a7a5c)    #9 0x56d42b7=
0d644  (/build/ubuntu-2604-clang-factory--disable-lz4/build/tests/unit_test=
s/openvpn/user_pass_testdriver+0x36644) (BuildId: 77a8ae7e5aae80a50b9a11553=
a603078b6b0a77a)SUMMARY: AddressSanitizer: 272 byte(s) leaked in 2 allocati=
on(s)=2EFAIL user_pass_testdriver (exit status: 1)<br>```</p><p class=3D"bl=
ocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">haven&#39;t c=
hecked what is happening there, just copy-pasting the error</p></li></ul></=
li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2448?usp=3Demail">change 2448</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>=

<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"di=
splay:none"> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </=
div>
<div style=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div st=
yle=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"=
> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2E=
sourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention:=
 Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 19 Dec 2026 21:43:18=
 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<=
div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--fd9Km/jf1E4=--


--===============4516494473032038489==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4516494473032038489==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4516494473032038489==--

