Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD998606A334
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aV4wcjU5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OR/ReSnR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Mq6Q3Ld6;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSzC86sr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i+Km4y+/qV6JEhXEO9791jzn+JBhBYXG9D0hqNA8dfo=; b=aV4wcjU5jBCOjXQLn0bzAKx1YJ
	H4nz8M/E59a5JIeJ/jBRwCI+Cf9mQspgZjG0EQtUodA2OonOMP8a0oRBY0tiUGQQ+tlq3psEEHCMH
	AmSy71hssMeNyLiRDparxyfMTZSxqcdjaJoz4+lyqak8vq6TDVOQkEYrApKjX+WL53NA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfe15-000000005HD-2B0v;
	Mon, 21 Dec 2026 14:05:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xfe13-000000005Gk-3LRh
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:05:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=2DH06X5cWL1SwC5gEy+riL2idTbHmMQ6a6VmvWOqZu4=; b=O
 R/ReSnRlwNfpEW16cR7VUnYhWwv1CHIc1MaUGUTNJfldjGCPkDN/6Rdy040T0pf7BUZNU74Dj4sfP
 ad7PUQcP+zoalpNa2aszw9XUT42I2KLnwQjTksY+wEgmCXwyUrUSBcTZhF8ev2OleSxYO0ih7zREy
 8rIsgnqSE5yxKz2I=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=2DH06X5cWL1SwC5gEy+riL2idTbHmMQ6a6VmvWOqZu4=; b=Mq6Q3Ld6wiKrmoPy/cjiSelU77
 R0z56Ju9SVD1+jA74s3IALp9Culb7eyFJ4c44UdSTiNoTf4WrTVo/hparrW3TrGPhhTSVUWCzlHJZ
 2MHq3A3IT9M4vgX/ADFbOGprED6OrjMzgeszladAgoCxy8S4a64rq9aYfXeAcPVVLqFc=;
Received: from mail-ej1-f47.google.com ([209.85.218.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfe11-0000000048S-05Vf for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:05:29 +0000
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso483569666b.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 06:05:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797861920; cv=none;
 d=google.com; s=arc-20260327;
 b=EIaI4IHZDC3pfIcXnxiwX58uYq3QLK4hIHxCtcPPy6NkO6ufWdpKEmgMnWg4HCCHDS
 Do+pMujTP8r3zYPtwZcvqMfHZ9s9I0PJEtxGh4Q2byudtBUlLPpoB82hiOlO89ZzPAPN
 ddN0+88WWmpcaiDiwEEF/Z15P7h2y7UenHiBAn/6ggzAA1T6kt0hglL1V30Flnsmgo7Y
 36BJ9JbQXSxjXSeUJ+hzq32GnhSC0AUwOcdfQ/RodewPeJZB04wT68qrlFDFx8dyMmLU
 yL0QRzOls8pnaZ886vRFIrAr7YmL838Yd2SASUK8/LWSIZJ2rCX/cwH0rln+8NH3c4NC
 8tSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=2DH06X5cWL1SwC5gEy+riL2idTbHmMQ6a6VmvWOqZu4=;
 fh=smFMnpMLUi6k21YXaw5DkLGkElwEoU9Lpgj5AEcAeOg=;
 b=ga+LS707sNJTD8GfgP9qJmh2nj/wdNlR92EoKfTmY4+O6vffSn8NbTf66+PpxGiEbC
 /ZRq4r6lBYVZMYymrq5K/xEXffLXiQlotNToeGT75wAeWyp3dn+l1/1YCXRFP0/TPNEH
 x2T2hlnKegBMmsG4bAO+VOlTLvpSkA/rzQa+fIQ5cupOUvZxeByzOP2dHGd8P/MNmucu
 WdMKp3lZdoAPE59wfIq2BSdn+fPW9VvusR2LRu/gneAnaskQkFSbAhFN/sfyfUr9Bt+Y
 tSx4hyJAx7pkezRrPDe5kzeHb2yO6BoMoBWNOtPvSl07gfL2tX5z24d51j7U1HVPATIn
 tFmw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797861920; x=1798466720; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2DH06X5cWL1SwC5gEy+riL2idTbHmMQ6a6VmvWOqZu4=;
 b=SSzC86srez7ZYXMKXsv+5B3lLEZveJW2+oKkXuOtlmUAMkH2wSwhRk+mdiMqmW5C0k
 SdZcAUjCQ1kCbDOV667ezjdE5ikn+Qrwh8Mpy3UuazVd6RxQgx52IPPGdc/dQAcIuMMW
 qi7ObjvDT89eWhfZuetYV9OCZIpaJldjDFi8AaAM7tXJXwdsOJf0zyh+FH8vBGQlJk53
 3CPUNUyCSb/yHHhgbfo27HiYFTqmD+r6RKwr7lSBIpnx9MN4eiYPjU5fYIkRL4h6OZNw
 mb5HYLr1aVWj35YGLcxbS9WZzkykjS36LBPJdXORJ9pQv+Bhu2nZvwDbJRBPL+rQPGWj
 Is8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861920; x=1798466720;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2DH06X5cWL1SwC5gEy+riL2idTbHmMQ6a6VmvWOqZu4=;
 b=xkRFG9cBaj5D5J4BS54AieI3IVeB77kFXFq5C/HyRmLoDKeVssczmk2mI44xD0PgWo
 pdKIxA8H6FV3O5SnsG9llBro3i5AhTB7ToibuWRKt6Be94zNmXG3Q6N//qOwjksOZ6ou
 XHkEXXp6Mq40hfX0OTNjwBi1EBQVSPYQcZthJdB/lbj61Z2FvhbrS8fdNK1EE6miH5is
 Ci3OAxp0w8SvlltFp3S1Pv+arfyUbWxBNWyCi8uXjpyvJCI54QQry4uS+lhsYSxIrSAk
 tO1cQsc7j/TqtJDPrA6TXVRQa997kkWEFQ23bKe3uBFtfVqEEONy3i/zRd1ABfkQxRkK
 WfIQ==
X-Gm-Message-State: AB4q+uE9gGC/I095kOPWJS+RxNCjQc1TMRXABe20EKwyftIckqVbxfCh
 mQe0JbTegVmv9X2uFiOu3TS/J0xjhJQe5mlehyhXIHhUKODLGCDiLQ7hLlSO6tm3jfpuSF1mMQC
 qPmf1VY4oU/Devmel/ZjEqC3v25mMKTd6ZQ==
X-Gm-Gg: AZFdTZc06iVEhNQol5wx2HebcC9SqS9mSIOKlTl5WEXqnpbKJV5X8ctCFym/fZehKLa
 0OeqatXreDcXmG878Y+WNekF/ldnlM0IRuWCXNTYxrq2WSMgaaKtKO0+sycFJfK8FULjnoGamIm
 BXN4Ipf/iHLP5xX6G3bEpvB02irIQsRKfYOC3zyyDtgeVxqWYBD6dUVGJlAHTJMMPG4sIB/ABGZ
 zbi9AdCV358tefjkYqeRVtUJXCqsmKkAnsTtAV4dHWUeIC4DpLpuNGDCBUpv2wiGGjtbHD9PG7i
 BtCAkywLQkqC+VK9x/7ANZP1P/OW4KI2zce/DDoKEUCdu/vKpLZRzTzha8u+uaUe4aFBbuqWXN8
 M7c/fcYNzAj/IyTnn2Kg118MVY11ellkkE7NC7FbbUNs2OAzyznjT9p131g==
X-Received: by 2002:a17:907:d28:b0:c56:4e60:6165 with SMTP id
 a640c23a62f3a-c599c20d89bmr436442666b.1.1797861920082; Mon, 21 Dec 2026
 06:05:20 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 06:05:18 -0800
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 08:03:18 -0600
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <aykd-ZH7_3fMh9Ro@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <aykd-ZH7_3fMh9Ro@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:05:18 -0800
X-Gm-Features: Aa3M54obQkKet5gpRZnoqo-aWP4FVZzNj4vE_LaMcwfrZ2a1MfUrFe7sYuJ3VKw
Message-ID: <CAKcchauorvuUa_aE+XbOFCofAUsFPDSShU+0Ts=nXE9rz4tezQ@mail.gmail.com>
To: frank@lichtenheld.com
Content-Type: multipart/mixed; boundary="0000000000001a4a0f066325598b"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfe11-0000000048S-05Vf
Subject: Re: [Openvpn-devel] [PATCH] Add optional Landlock filesystem
 sandbox (--sandbox landlock)
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: gert@greenie.muc.de, openvpn-devel@lists.sourceforge.net
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001a4a0f066325598b
Content-Type: multipart/alternative; boundary="0000000000001a4a0e0663255989"

--0000000000001a4a0e0663255989
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

Thanks for putting it into Gerrit and for the review. v2 is attached. It
keeps the Change-Id, so it should become patch set 2. Going through your
comments:

- Separate test runner, CMake placement, Makefile.am: the tests now run
in test_misc (test_sandbox.c plus a small header, like test_schedule),
so the extra driver and the oddly placed target_sources() are gone. I
also moved sandbox.c to its alphabetical place in both source lists.

- Forward declarations in sandbox.h: it includes buffer.h now. I kept
"struct options;" because options.h includes sandbox.h for enum
sandbox_type, so including options.h back would be circular. There is
a one-line comment saying so.

- gc_arena as a member: done. struct sandbox_rules has its own gc_arena,
with sandbox_rules_new() and sandbox_rules_free() like argv, and the gc
argument is gone from the other functions.

- TARGET_LINUX: agreed. The rule list, its flags and the Landlock code
are all under TARGET_LINUX now. Only option parsing and
sandbox_apply() are built everywhere. I used a FAKE_ANDROID cmake build
to check the non-Linux side.

- OPTION_READ in the test: it is in sandbox.h now as SANDBOX_OPTION_FILE
and both files use it.

- unsigned int: done.

- cppcheck badBitmaskCheck: I went with forcing it. The rights added
after ABI 1 (REFER, TRUNCATE, IOCTL_DEV) are now defined in sandbox.c
when the kernel headers lack them. They are fixed kernel ABI values,
and the ABI version of the running kernel still decides which ones are
used. That removes landlock_truncate() and the #ifdefs. One side
effect: builds with older headers (e.g. Debian 12) now also restrict
device ioctls on kernels with ABI 5 or later, like builds with new
headers already did. /dev/net/tun and /dev/null keep that right, and
the end-to-end test reopens tun on SIGHUP.

- cppcheck deallocuse: I don't see why either. fp is used once, by the
fclose() itself, so I read it as a false positive, probably from the
fclose() sitting inside the assert macro. test_user_pass.c has the same
line but isn't flagged, I guess because it opens the file with
platform_fopen(), which cppcheck doesn't track. Moving the fclose()
into its own statement silences it.

I reproduced all four cppcheck warnings on patch set 1 with cppcheck
2.23.1 and the run-cppcheck.sh flags; with v2, sandbox.c, test_sandbox.c
and test_misc.c are clean. make check passes on Linux 6.18 (Landlock ABI
7), except t_net.sh, which needs a dummy interface this box doesn't
have. cmake builds with and without linux/landlock.h pass ctest, and the
end-to-end server and client test still passes 25 of 25. I also switched
the AI note to the Assisted-by: trailer used elsewhere in the tree.

The test_misc and CMakeLists.txt changes will conflict with the
dhcp-option fix (2438), as both add to test_misc. The conflict is
trivial, and I'll rebase whichever one goes in second.

Regards,
Robson

On Mon, Dec 21, 2026 07:39 AM, Frank Lichtenheld <frank@lichtenheld.com>
wrote:

> On Sat, Dec 19, 2026 at 08:12:27AM -0800, Robson Pereira wrote:
> > Hi Gert, Frank,
> >
> > A gentle ping on this one. It still applies cleanly to current master
> > (1564f92). Frank, if it helps, could you put it into Gerrit like the
> > crl-verify and dhcp-option patches, so it gets the CI builds? I'll
> > follow the review there.
> >
> > I know it's a much bigger patch than those two, so no rush. If you'd
> > rather I split it differently or send a rebased v2, just say.
>
> https://gerrit.openvpn.net/c/openvpn/+/2452
>
> Also added some comments.
>
> Regards,
> --
>   Frank Lichtenheld
>

--0000000000001a4a0e0663255989
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Frank,<br><br>Thanks for putting it into G=
errit and for the review. v2 is attached. It<br>keeps the Change-Id, so it =
should become patch set 2. Going through your<br>comments:<br><br>- Separat=
e test runner, CMake placement, Makefile.am: the tests now run<br>  in test=
_misc (test_sandbox.c plus a small header, like test_schedule),<br>  so the=
 extra driver and the oddly placed target_sources() are gone. I<br>  also m=
oved sandbox.c to its alphabetical place in both source lists.<br><br>- For=
ward declarations in sandbox.h: it includes buffer.h now. I kept<br>  &quot=
;struct options;&quot; because options.h includes sandbox.h for enum<br>  s=
andbox_type, so including options.h back would be circular. There is<br>  a=
 one-line comment saying so.<br><br>- gc_arena as a member: done. struct sa=
ndbox_rules has its own gc_arena,<br>  with sandbox_rules_new() and sandbox=
_rules_free() like argv, and the gc<br>  argument is gone from the other fu=
nctions.<br><br>- TARGET_LINUX: agreed. The rule list, its flags and the La=
ndlock code<br>  are all under TARGET_LINUX now. Only option parsing and<br=
>  sandbox_apply() are built everywhere. I used a FAKE_ANDROID cmake build<=
br>  to check the non-Linux side.<br><br>- OPTION_READ in the test: it is i=
n sandbox.h now as SANDBOX_OPTION_FILE<br>  and both files use it.<br><br>-=
 unsigned int: done.<br><br>- cppcheck badBitmaskCheck: I went with forcing=
 it. The rights added<br>  after ABI 1 (REFER, TRUNCATE, IOCTL_DEV) are now=
 defined in sandbox.c<br>  when the kernel headers lack them. They are fixe=
d kernel ABI values,<br>  and the ABI version of the running kernel still d=
ecides which ones are<br>  used. That removes landlock_truncate() and the #=
ifdefs. One side<br>  effect: builds with older headers (e.g. Debian 12) no=
w also restrict<br>  device ioctls on kernels with ABI 5 or later, like bui=
lds with new<br>  headers already did. /dev/net/tun and /dev/null keep that=
 right, and<br>  the end-to-end test reopens tun on SIGHUP.<br><br>- cppche=
ck deallocuse: I don&#39;t see why either. fp is used once, by the<br>  fcl=
ose() itself, so I read it as a false positive, probably from the<br>  fclo=
se() sitting inside the assert macro. test_user_pass.c has the same<br>  li=
ne but isn&#39;t flagged, I guess because it opens the file with<br>  platf=
orm_fopen(), which cppcheck doesn&#39;t track. Moving the fclose()<br>  int=
o its own statement silences it.<br><br>I reproduced all four cppcheck warn=
ings on patch set 1 with cppcheck<br>2.23.1 and the run-cppcheck.sh flags; =
with v2, sandbox.c, test_sandbox.c<br>and test_misc.c are clean. make check=
 passes on Linux 6.18 (Landlock ABI<br>7), except t_net.sh, which needs a d=
ummy interface this box doesn&#39;t<br>have. cmake builds with and without =
linux/landlock.h pass ctest, and the<br>end-to-end server and client test s=
till passes 25 of 25. I also switched<br>the AI note to the Assisted-by: tr=
ailer used elsewhere in the tree.<br><br>The test_misc and CMakeLists.txt c=
hanges will conflict with the<br>dhcp-option fix (2438), as both add to tes=
t_misc. The conflict is<br>trivial, and I&#39;ll rebase whichever one goes =
in second.<br><br>Regards,<br>Robson</div></body></html><br><div class=3D"g=
mail_extra"><div>On Mon, Dec 21, 2026 07:39 AM, Frank Lichtenheld &lt;<a hr=
ef=3D"mailto:frank@lichtenheld.com">frank@lichtenheld.com</a>&gt; wrote:<br=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">On Sat, Dec 19, 2026 at 08:12:27AM -0800, R=
obson Pereira wrote:<br>
&gt; Hi Gert, Frank,<br>
&gt; <br>
&gt; A gentle ping on this one. It still applies cleanly to current master<=
br>
&gt; (1564f92). Frank, if it helps, could you put it into Gerrit like the<b=
r>
&gt; crl-verify and dhcp-option patches, so it gets the CI builds? I&#39;ll=
<br>
&gt; follow the review there.<br>
&gt; <br>
&gt; I know it&#39;s a much bigger patch than those two, so no rush. If you=
&#39;d<br>
&gt; rather I split it differently or send a rebased v2, just say.<br>
<br>
<a href=3D"https://gerrit.openvpn.net/c/openvpn/+/2452" rel=3D"noreferrer" =
target=3D"_blank">https://gerrit.openvpn.net/c/o<wbr>penvpn/+/2452</a><br>
<br>
Also added some comments.<br>
<br>
Regards,<br>
-- <br>
=C2=A0 Frank Lichtenheld<br>
</blockquote></div></div>

--0000000000001a4a0e0663255989--
--0000000000001a4a0f066325598b
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0001-Add-optional-Landlock-filesystem-sandbox-sandbox-lan.patch"
Content-Disposition: attachment; 
	filename="0001-Add-optional-Landlock-filesystem-sandbox-sandbox-lan.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: a98d77fec8e7e642_0.1

RnJvbSA4MTcxYmU5NDVlYjgyMmE2MmNlNTdhNGFjNjI5MDBkMWU5ZTUwMDllIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAyIERlYyAyMDI2IDEyOjQ3OjAxIC0wNTAwClN1YmplY3Q6IFtQQVRDSCB2
Ml0gQWRkIG9wdGlvbmFsIExhbmRsb2NrIGZpbGVzeXN0ZW0gc2FuZGJveCAoLS1zYW5kYm94CiBs
YW5kbG9jaykKCkFkZCBhIG5ldyBvcHRpb24sIC0tc2FuZGJveCBsYW5kbG9jaywgdGhhdCB1c2Vz
IExhbmRsb2NrIChMaW51eCA1LjEzKykKdG8gcmVzdHJpY3QgZmlsZXN5c3RlbSBhY2Nlc3MgYWZ0
ZXIgaW5pdGlhbGl6YXRpb24gdG8gdGhlIGZpbGVzIE9wZW5WUE4Kc3RpbGwgbmVlZHMuIEl0IGlz
IGFwcGxpZWQgb25jZSBpbiBkb191aWRfZ2lkX2Nocm9vdCgpLCBhZnRlciAtLXVzZXIsCi0tZ3Jv
dXAsIC0tY2hyb290IGFuZCAtLXNldGNvbiwgc28gaXQgY292ZXJzIHRoZSBzYW1lIHdpbmRvdyBh
cyB0aGUKcHJpdmlsZWdlIGRyb3AgYW5kIHN0YXlzIGluIGVmZmVjdCBhY3Jvc3MgU0lHVVNSMSBh
bmQgU0lHSFVQIHJlc3RhcnRzLgoKVGhlIGFsbG93bGlzdCBpcyBkZXJpdmVkIGZyb20gdGhlIG9w
dGlvbnMgaW4gdXNlOiB0aGUgY29uZmlnIGZpbGUsIFRMUwpmaWxlcywgdGhlIENSTCwgY3JlZGVu
dGlhbCBmaWxlcywgLS1jbGllbnQtY29uZmlnLWRpciwgdGhlIC0tc3RhdHVzIGFuZAotLWlmY29u
ZmlnLXBvb2wtcGVyc2lzdCBmaWxlcyBhbmQgLS10bXAtZGlyLCBwbHVzIHRoZSBzeXN0ZW0gZmls
ZXMKbmVlZGVkIGZvciBuYW1lIHJlc29sdXRpb24sIHRpbWUgem9uZXMsIGxvYWRpbmcgc2hhcmVk
IGxpYnJhcmllcyBhbmQKcmVvcGVuaW5nIHRoZSB0dW4gZGV2aWNlLiBFdmVyeXRoaW5nIGVsc2Ug
YmVjb21lcyBpbmFjY2Vzc2libGUsCmluY2x1ZGluZyBleGVjdXRpbmcgYW55IHByb2dyYW0uIElu
bGluZSBmaWxlcyBhcmUgbm90IGluY2x1ZGVkLgoKRmlsZXMgbmFtZWQgYnkgb3B0aW9ucyBhcmUg
Y29tbW9ubHkgcmVwbGFjZWQgYnkgcmVuYW1lIChhIHJlbmV3ZWQgQ1JMLAphIGNvbmZpZyBmaWxl
IHNhdmVkIGJ5IGFuIGVkaXRvciksIGFuZCBMYW5kbG9jayBydWxlcyBhcmUgYm91bmQgdG8KaW5v
ZGVzLiBBIHJ1bGUgZm9yIHRoZSBmaWxlIGFsb25lIHdvdWxkIGJyZWFrIENSTCByZWxvYWRzIGFm
dGVyIGV2ZXJ5CnJlbmV3YWwgYW5kIFNJR0hVUCBhZnRlciBldmVyeSBjb25maWcgZWRpdCwgc28g
cmVhZCBhY2Nlc3MgaXMgZ3JhbnRlZAp0byB0aGUgZGlyZWN0b3J5IGhvbGRpbmcgZWFjaCBzdWNo
IGZpbGUgaW5zdGVhZCwgZXhjZXB0IGZvciBmaWxlcyB0aGF0CmxpdmUgZGlyZWN0bHkgaW4gLyBv
ciAvZXRjLgoKRm9sbG93aW5nIE9wZW5TU0gsIHRoZSBjb2RlIGlzIHNwbGl0IGludG8gYSBydWxl
IGxpc3Qgd2l0aCBhYnN0cmFjdAphY2Nlc3MgZmxhZ3MgYW5kIGEgYmFja2VuZCB0aGF0IGFwcGxp
ZXMgaXQsIGFuZCB0aGUgb3B0aW9uIHRha2VzIHRoZQpiYWNrZW5kIG5hbWUsIHNvIHRoYXQgb3Ro
ZXIgbWVjaGFuaXNtcyAoZS5nLiBvbiBtYWNPUykgY2FuIGJlIGFkZGVkCmxhdGVyIHdpdGhvdXQg
bmV3IG9wdGlvbnMuIEFzIExhbmRsb2NrIGlzIHRoZSBvbmx5IGJhY2tlbmQgc28gZmFyLCB0aGUK
cnVsZSBsaXN0IGlzIG9ubHkgYnVpbHQgb24gTGludXguIEFsc28gbGlrZSBPcGVuU1NIJ3MgbW9u
aXRvciwgd29yayB0aGF0Cm5lZWRzIHByaXZpbGVnZXMgc3RheXMgb3V0c2lkZSB0aGUgc2FuZGJv
eDogd2l0aCAtLXNhbmRib3ggdGhlIGV4aXN0aW5nCmRucy11cGRvd24gcnVubmVyIGlzIGFsd2F5
cyB1c2VkLCBhbmQgaXQgaXMgc3RhcnRlZCBiZWZvcmUgcHJpdmlsZWdlcwphcmUgZHJvcHBlZCwg
c28gRE5TIHNldHRpbmdzIGNhbiBzdGlsbCBiZSBhcHBsaWVkIGFuZCByZXZlcnRlZC4KClJlc3Ry
aWN0aW9ucyBpbiB0aGlzIGZpcnN0IHN0ZXA6CgogLSAtLXNhbmRib3ggaXMgcmVmdXNlZCB0b2dl
dGhlciB3aXRoIC0tc2NyaXB0LXNlY3VyaXR5IDIgb3IgaGlnaGVyIGFuZAogICB3aXRoIC0tcGx1
Z2luLCBhcyB0aG9zZSB3b3VsZCBydW4gaW5zaWRlIHRoZSBzYW5kYm94IHdpdGgKICAgbm9fbmV3
X3ByaXZzIHNldCwgd2hpY2ggYnJlYWtzIHNldHVpZCBoZWxwZXJzIHN1Y2ggYXMgc3VkbwogLSBp
dCBpcyByZWZ1c2VkIGluIC0tZW5hYmxlLWlwcm91dGUyIGJ1aWxkcywgd2hpY2ggZXhlY3V0ZSBp
cCg4KQogLSBhIGtlcm5lbCB3aXRob3V0IExhbmRsb2NrIHN1cHBvcnQgaXMgYSBmYXRhbCBlcnJv
ciByYXRoZXIgdGhhbiBhCiAgIHdhcm5pbmcsIHNpbmNlIHRoZSB1c2VyIGV4cGxpY2l0bHkgYXNr
ZWQgZm9yIHRoZSBzYW5kYm94CgpOZXcgdW5pdCB0ZXN0cyBpbiB0aGUgdGVzdF9taXNjIGRyaXZl
ciBjb3ZlciBvcHRpb24gcGFyc2luZywgYnVpbGRpbmcKdGhlIHJ1bGUgbGlzdCBmcm9tIG9wdGlv
bnMsIGFuZCBhcHBseWluZyBhIHJlYWwgTGFuZGxvY2sgcnVsZXNldCBpbiBhCmZvcmtlZCBjaGls
ZCwgY2hlY2tpbmcgYWxsb3dlZCBhbmQgZGVuaWVkIHJlYWRzLCB3cml0ZXMsIGZpbGUgY3JlYXRp
b24sCmV4ZWN1dGlvbiwgYW5kIGZpbGVzIHJlcGxhY2VkIGJ5IHJlbmFtZS4gVGhlIExhbmRsb2Nr
IHBhcnQgaXMgc2tpcHBlZApvbiBrZXJuZWxzIHdpdGhvdXQgTGFuZGxvY2sgc3VwcG9ydC4KCkFz
c2lzdGVkLWJ5OiBDbGF1ZGUgQ29kZTpjbGF1ZGUtb3B1cy01LTUKQ2hhbmdlLUlkOiBJNThlZGQz
MzZiMWUxODhjODI0ODNiYjFhZTA5NDgwYzcwOTUzNzhjOApTaWduZWQtb2ZmLWJ5OiBSb2Jzb24g
UGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNvbT4KLS0tCiBDTWFrZUxpc3RzLnR4dCAgICAg
ICAgICAgICAgICAgICAgICAgICAgfCAgIDUgKwogQ2hhbmdlcy5tZCAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHwgICA5ICsKIGNvbmZpZy5oLmNtYWtlLmluICAgICAgICAgICAgICAgICAg
ICAgICB8ICAgMyArCiBjb25maWd1cmUuYWMgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAg
IDEgKwogZG9jL21hbi1zZWN0aW9ucy9nZW5lcmljLW9wdGlvbnMucnN0ICAgIHwgIDY0ICsrKwog
c3JjL29wZW52cG4vTWFrZWZpbGUuYW0gICAgICAgICAgICAgICAgIHwgICAxICsKIHNyYy9vcGVu
dnBuL2Rucy5jICAgICAgICAgICAgICAgICAgICAgICB8ICAgOSArCiBzcmMvb3BlbnZwbi9kbnMu
aCAgICAgICAgICAgICAgICAgICAgICAgfCAgMTMgKwogc3JjL29wZW52cG4vaW5pdC5jICAgICAg
ICAgICAgICAgICAgICAgIHwgIDMwICstCiBzcmMvb3BlbnZwbi9vcHRpb25zLmMgICAgICAgICAg
ICAgICAgICAgfCAgNDIgKysKIHNyYy9vcGVudnBuL29wdGlvbnMuaCAgICAgICAgICAgICAgICAg
ICB8ICAgMiArCiBzcmMvb3BlbnZwbi9zYW5kYm94LmMgICAgICAgICAgICAgICAgICAgfCA1NzAg
KysrKysrKysrKysrKysrKysrKysrKysrCiBzcmMvb3BlbnZwbi9zYW5kYm94LmggICAgICAgICAg
ICAgICAgICAgfCAxNzIgKysrKysrKwogdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL01ha2VmaWxl
LmFtICAgIHwgICAyICsKIHRlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi90ZXN0X21pc2MuYyAgICB8
ICAxMiArLQogdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL3Rlc3Rfc2FuZGJveC5jIHwgNDE0ICsr
KysrKysrKysrKysrKysrCiB0ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9zYW5kYm94Lmgg
fCAgNDMgKysKIDE3IGZpbGVzIGNoYW5nZWQsIDEzODkgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlv
bnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBzcmMvb3BlbnZwbi9zYW5kYm94LmMKIGNyZWF0ZSBt
b2RlIDEwMDY0NCBzcmMvb3BlbnZwbi9zYW5kYm94LmgKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0
cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9zYW5kYm94LmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0
ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9zYW5kYm94LmgKCmRpZmYgLS1naXQgYS9DTWFr
ZUxpc3RzLnR4dCBiL0NNYWtlTGlzdHMudHh0CmluZGV4IDk3YWE4MWIyLi4yZjZlMzU0NiAxMDA2
NDQKLS0tIGEvQ01ha2VMaXN0cy50eHQKKysrIGIvQ01ha2VMaXN0cy50eHQKQEAgLTI5NCw2ICsy
OTQsNyBAQCBjaGVja19pbmNsdWRlX2ZpbGVzKHBvbGwuaCBIQVZFX1BPTExfSCkKIGNoZWNrX2lu
Y2x1ZGVfZmlsZXMoIiR7TkVURVhUUkF9O3Jlc29sdi5oIiBIQVZFX1JFU09MVl9IKQogY2hlY2tf
aW5jbHVkZV9maWxlcyhzeXMvaW9jdGwuaCBIQVZFX1NZU19JT0NUTF9IKQogY2hlY2tfaW5jbHVk
ZV9maWxlcyhzeXMvaW5vdGlmeS5oIEhBVkVfU1lTX0lOT1RJRllfSCkKK2NoZWNrX2luY2x1ZGVf
ZmlsZXMobGludXgvbGFuZGxvY2suaCBIQVZFX0xJTlVYX0xBTkRMT0NLX0gpCiBjaGVja19pbmNs
dWRlX2ZpbGVzKCIke05FVEVYVFJBfTtzeXMvdWlvLmgiIEhBVkVfU1lTX1VJT19IKQogY2hlY2tf
aW5jbHVkZV9maWxlcyhzeXMvdW4uaCBIQVZFX1NZU19VTl9IKQogY2hlY2tfaW5jbHVkZV9maWxl
cyhzeXMvd2FpdC5oIEhBVkVfU1lTX1dBSVRfSCkKQEAgLTYwMSw2ICs2MDIsOCBAQCBzZXQoU09V
UkNFX0ZJTEVTCiAgICAgc3JjL29wZW52cG4vcm91dGUuaAogICAgIHNyYy9vcGVudnBuL3J1bl9j
b21tYW5kLmMKICAgICBzcmMvb3BlbnZwbi9ydW5fY29tbWFuZC5oCisgICAgc3JjL29wZW52cG4v
c2FuZGJveC5jCisgICAgc3JjL29wZW52cG4vc2FuZGJveC5oCiAgICAgc3JjL29wZW52cG4vc2No
ZWR1bGUuYwogICAgIHNyYy9vcGVudnBuL3NjaGVkdWxlLmgKICAgICBzcmMvb3BlbnZwbi9zZXNz
aW9uX2lkLmMKQEAgLTg3NSw5ICs4NzgsMTEgQEAgaWYgKEJVSUxEX1RFU1RJTkcpCiAKICAgICB0
YXJnZXRfc291cmNlcyh0ZXN0X21pc2MgUFJJVkFURQogICAgICAgICB0ZXN0cy91bml0X3Rlc3Rz
L29wZW52cG4vbW9ja19nZXRfcmFuZG9tLmMKKyAgICAgICAgdGVzdHMvdW5pdF90ZXN0cy9vcGVu
dnBuL3Rlc3Rfc2FuZGJveC5jCiAgICAgICAgIHRlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi90ZXN0
X3NjaGVkdWxlLmMKICAgICAgICAgc3JjL29wZW52cG4vb3B0aW9uc191dGlsLmMKICAgICAgICAg
c3JjL29wZW52cG4vb3RpbWUuYworICAgICAgICBzcmMvb3BlbnZwbi9zYW5kYm94LmMKICAgICAg
ICAgc3JjL29wZW52cG4vc3NsX3V0aWwuYwogICAgICAgICBzcmMvb3BlbnZwbi9saXN0LmMKICAg
ICAgICAgc3JjL29wZW52cG4vc2Vzc2lvbl9pZC5jCmRpZmYgLS1naXQgYS9DaGFuZ2VzLm1kIGIv
Q2hhbmdlcy5tZAppbmRleCBhMmYyYTY5Mi4uMTQ0ZGFlMTIgMTAwNjQ0Ci0tLSBhL0NoYW5nZXMu
bWQKKysrIGIvQ2hhbmdlcy5tZApAQCAtMSw1ICsxLDE0IEBACiAjIE92ZXJ2aWV3IG9mIGNoYW5n
ZXMgaW4gMi44CiAKKyMjIE5ldyBmZWF0dXJlcworCisqICoqT3B0aW9uYWwgZmlsZXN5c3RlbSBz
YW5kYm94IG9uIExpbnV4IChgLS1zYW5kYm94IGxhbmRsb2NrYCkqKgorCisgIFRoZSBuZXcgYC0t
c2FuZGJveCBsYW5kbG9ja2Agb3B0aW9uIHVzZXMgTGFuZGxvY2sgdG8gcmVzdHJpY3QgT3BlblZQ
TiwKKyAgYWZ0ZXIgaW5pdGlhbGl6YXRpb24sIHRvIHRoZSBmaWxlcyBpdCBzdGlsbCBuZWVkcy4g
VGhlIGxpc3Qgb2YgZmlsZXMgaXMKKyAgZGVyaXZlZCBmcm9tIHRoZSBvcHRpb25zIGluIHVzZS4g
SXQgY2Fubm90IGJlIGNvbWJpbmVkIHdpdGggdXNlci1kZWZpbmVkCisgIHNjcmlwdHMgb3IgcGx1
Z2lucyB5ZXQuIFNlZSBgLS1zYW5kYm94YCBpbiB0aGUgbWFudWFsIGZvciBkZXRhaWxzLgorCiAj
IyBVc2VyLXZpc2libGUgQ2hhbmdlcwogCiAqICoqUGFyc2luZyBEaXN0aW5ndWlzaGVkIE5hbWVz
IGluIGNlcnRpZmljYXRlcyoqCmRpZmYgLS1naXQgYS9jb25maWcuaC5jbWFrZS5pbiBiL2NvbmZp
Zy5oLmNtYWtlLmluCmluZGV4IGFhMjE1MzJlLi5hMTAyODUxMiAxMDA2NDQKLS0tIGEvY29uZmln
LmguY21ha2UuaW4KKysrIGIvY29uZmlnLmguY21ha2UuaW4KQEAgLTI5MSw2ICsyOTEsOSBAQAog
LyogRGVmaW5lIHRvIDEgaWYgeW91IGhhdmUgdGhlIDxzeXMvaW5vdGlmeS5oPiBoZWFkZXIgZmls
ZS4gKi8KICNjbWFrZWRlZmluZSBIQVZFX1NZU19JTk9USUZZX0gKIAorLyogRGVmaW5lIHRvIDEg
aWYgeW91IGhhdmUgdGhlIDxsaW51eC9sYW5kbG9jay5oPiBoZWFkZXIgZmlsZS4gKi8KKyNjbWFr
ZWRlZmluZSBIQVZFX0xJTlVYX0xBTkRMT0NLX0gKKwogLyogRGVmaW5lIHRvIDEgaWYgeW91IGhh
dmUgdGhlIDxzeXMvaW9jdGwuaD4gaGVhZGVyIGZpbGUuICovCiAjY21ha2VkZWZpbmUgSEFWRV9T
WVNfSU9DVExfSAogCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5k
ZXggODAzNDk4ZDAuLjViMDI2ZTE2IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29u
ZmlndXJlLmFjCkBAIC02MTksNiArNjE5LDcgQEAgQUNfQ0hFQ0tfSEVBREVSUygKIAldLAogCVto
YXZlX3RhcF9oZWFkZXI9InllcyJdCiApCitBQ19DSEVDS19IRUFERVJTKFtsaW51eC9sYW5kbG9j
ay5oXSkKIENGTEFHUz0iJHtvbGRfQ0ZMQUdTfSIKIHRlc3QgIiR7aGF2ZV90YXBfaGVhZGVyfSIg
PSAieWVzIiB8fCBBQ19NU0dfRVJST1IoW25vIHRhcCBoZWFkZXIgY291bGQgYmUgZm91bmRdKQog
CmRpZmYgLS1naXQgYS9kb2MvbWFuLXNlY3Rpb25zL2dlbmVyaWMtb3B0aW9ucy5yc3QgYi9kb2Mv
bWFuLXNlY3Rpb25zL2dlbmVyaWMtb3B0aW9ucy5yc3QKaW5kZXggMTdlNDM3MmQuLjJiYWJiZjdh
IDEwMDY0NAotLS0gYS9kb2MvbWFuLXNlY3Rpb25zL2dlbmVyaWMtb3B0aW9ucy5yc3QKKysrIGIv
ZG9jL21hbi1zZWN0aW9ucy9nZW5lcmljLW9wdGlvbnMucnN0CkBAIC0zMzksNiArMzM5LDcwIEBA
IHdoaWNoIG1vZGUgT3BlblZQTiBpcyBjb25maWd1cmVkIGFzLgogICBQbGVhc2Ugbm90ZSB0aGUg
c2luZ2xlIHF1b3RlIG1hcmtzIGFuZCB0aGUgZXNjYXBpbmcgb2YgdGhlIGJhY2tzbGFzaGVzCiAg
IChgYFxcYGApIGFuZCB0aGUgc3BhY2UgY2hhcmFjdGVyLgogCistLXNhbmRib3ggdHlwZQorICBS
ZXN0cmljdCBPcGVuVlBOIGFmdGVyIGluaXRpYWxpemF0aW9uIHNvIHRoYXQgaXQgY2FuIG9ubHkg
YWNjZXNzIHRoZQorICBmaWxlcyBpdCBzdGlsbCBuZWVkcy4gYGB0eXBlYGAgc2VsZWN0cyB0aGUg
bWVjaGFuaXNtLiBUaGUgb25seSB0eXBlCisgIHN1cHBvcnRlZCBzbyBmYXIgaXMgYGBsYW5kbG9j
a2BgLCB3aGljaCBuZWVkcyBMaW51eCA1LjEzIG9yIGxhdGVyIHdpdGgKKyAgTGFuZGxvY2sgZW5h
YmxlZCAoc2VlIHRoZSBgYGxzbT1gYCBrZXJuZWwgcGFyYW1ldGVyKS4KKworICBUaGUgc2FuZGJv
eCBpcyBhcHBsaWVkIG9uY2UsIGF0IHRoZSBzYW1lIHBvaW50IGFzIGBgLS11c2VyYGAsCisgIGBg
LS1ncm91cGBgLCBgYC0tY2hyb290YGAgYW5kIGBgLS1zZXRjb25gYDogYWZ0ZXIgaW5pdGlhbGl6
YXRpb24sIG9yCisgIGFmdGVyIHRoZSBmaXJzdCBzdWNjZXNzZnVsIGNvbm5lY3Rpb24gd2l0aCBg
YC0tY2xpZW50YGAsIGBgLS1wdWxsYGAgb3IKKyAgYGAtLXVwLWRlbGF5YGAuIEl0IHN0YXlzIGlu
IGVmZmVjdCBmb3IgdGhlIGxpZmV0aW1lIG9mIHRoZSBwcm9jZXNzLAorICBpbmNsdWRpbmcgYGBT
SUdVU1IxYGAgYW5kIGBgU0lHSFVQYGAgcmVzdGFydHMsIGFuZCBpcyBpbmhlcml0ZWQgYnkgY2hp
bGQKKyAgcHJvY2Vzc2VzLiBJZiB0aGUgc2FuZGJveCBjYW5ub3QgYmUgYXBwbGllZCwgZm9yIGV4
YW1wbGUgYmVjYXVzZSB0aGUKKyAga2VybmVsIGxhY2tzIExhbmRsb2NrIHN1cHBvcnQsIE9wZW5W
UE4gZXhpdHMgaW5zdGVhZCBvZiBjb250aW51aW5nCisgIHdpdGhvdXQgaXQuCisKKyAgVGhlIGZp
bGVzIHRoYXQgcmVtYWluIGFjY2Vzc2libGUgYXJlIGRlcml2ZWQgZnJvbSB0aGUgb3B0aW9ucyBp
biB1c2U6CisKKyAgLSByZWFkOiB0aGUgY29uZmlndXJhdGlvbiBmaWxlLCBgYC0tY2FgYCwgYGAt
LWNhcGF0aGBgLCBgYC0tY2VydGBgLAorICAgIGBgLS1leHRyYS1jZXJ0c2BgLCBgYC0ta2V5YGAs
IGBgLS1wa2NzMTJgYCwgYGAtLWRoYGAsIGBgLS1hc2twYXNzYGAsCisgICAgYGAtLXRscy1hdXRo
YGAsIGBgLS10bHMtY3J5cHRgYCwgYGAtLXRscy1jcnlwdC12MmBgLCBgYC0tY3JsLXZlcmlmeWBg
LAorICAgIGBgLS1hdXRoLXVzZXItcGFzc2BgLCBgYC0tYXV0aC1nZW4tdG9rZW4tc2VjcmV0YGAs
IHRoZSBgYC0tbWFuYWdlbWVudGBgCisgICAgcGFzc3dvcmQgZmlsZSwgcHJveHkgY3JlZGVudGlh
bCBmaWxlcyBhbmQgYGAtLWNsaWVudC1jb25maWctZGlyYGAuCisgICAgRmlsZXMgZ2l2ZW4gaW5s
aW5lIG9yIGFzIGBgc3RkaW5gYCBhcmUgcmVhZCBvbmx5IG9uY2UgYW5kIGFyZSBub3QKKyAgICBp
bmNsdWRlZC4KKworICAgIEJlY2F1c2Ugc3VjaCBmaWxlcyBhcmUgb2Z0ZW4gdXBkYXRlZCBieSBy
ZXBsYWNpbmcgdGhlbSB3aXRoIGEgbmV3CisgICAgZmlsZSAoYSByZW5ld2VkIENSTCwgYSBjZXJ0
aWZpY2F0ZSByZW5ld2VkIGJlZm9yZSBgYFNJR0hVUGBgLCBvciBhCisgICAgY29uZmlndXJhdGlv
biBmaWxlIHNhdmVkIGJ5IGFuIGVkaXRvciksIHJlYWQgYWNjZXNzIGlzIGdyYW50ZWQgdG8gdGhl
CisgICAgZGlyZWN0b3J5IGNvbnRhaW5pbmcgZWFjaCBmaWxlLCBpbmNsdWRpbmcgZXZlcnl0aGlu
ZyBiZWxvdyBpdCwgcmF0aGVyCisgICAgdGhhbiB0byB0aGUgZmlsZSBhbG9uZS4gRmlsZXMgbG9j
YXRlZCBkaXJlY3RseSBpbiBgYC9gYCBvciBgYC9ldGNgYAorICAgIGFyZSB0aGUgZXhjZXB0aW9u
OiBvbmx5IHRoZSBmaWxlIGl0c2VsZiBpcyBhY2Nlc3NpYmxlLiBLZWVwaW5nCisgICAgT3BlblZQ
TidzIGZpbGVzIGluIGEgZGlyZWN0b3J5IG9mIHRoZWlyIG93biwgc3VjaCBhcworICAgIGBgL2V0
Yy9vcGVudnBuL3NlcnZlcmBgLCBrZWVwcyB0aGlzIGFjY2VzcyBuYXJyb3cuCisgIC0gcmVhZCBh
bmQgd3JpdGU6IGBgLS1zdGF0dXNgYCBhbmQgYGAtLWlmY29uZmlnLXBvb2wtcGVyc2lzdGBgLgor
ICAtIGNyZWF0ZSBhbmQgcmVtb3ZlIGZpbGVzIGluOiBgYC0tdG1wLWRpcmBgLCBgYC0tdGxzLWV4
cG9ydC1jZXJ0YGAgYW5kCisgICAgdGhlIGBgLS1wb3J0LXNoYXJlYGAgam91cm5hbCBkaXJlY3Rv
cnkuCisgIC0gc3lzdGVtIGZpbGVzOiB0aG9zZSBuZWVkZWQgZm9yIG5hbWUgcmVzb2x1dGlvbiAo
YGAvZXRjL3Jlc29sdi5jb25mYGAsCisgICAgYGAvZXRjL2hvc3RzYGAsIGBgL2V0Yy9uc3N3aXRj
aC5jb25mYGAsIGBgL2V0Yy9nYWkuY29uZmBgLAorICAgIGBgL2V0Yy9ob3N0LmNvbmZgYCwgYGAv
ZXRjL3NlcnZpY2VzYGApLCB0aW1lIHpvbmUgZGF0YSwgc2hhcmVkCisgICAgbGlicmFyaWVzLCBg
YC9kZXYvbnVsbGBgLCBgYC9kZXYvcmFuZG9tYGAsIGBgL2Rldi91cmFuZG9tYGAgYW5kCisgICAg
YGAvZGV2L25ldC90dW5gYC4KKworICBOb3RoaW5nIGVsc2UgY2FuIGJlIHJlYWQsIHdyaXR0ZW4g
b3IgZXhlY3V0ZWQuIEZpbGVzIHRoYXQgd2VyZSBhbHJlYWR5CisgIG9wZW4gd2hlbiB0aGUgc2Fu
ZGJveCB3YXMgYXBwbGllZCwgc3VjaCBhcyB0aGUgYGAtLWxvZ2BgIGZpbGUsIHJlbWFpbgorICB1
c2FibGUuIFdpdGggYGAtLWNocm9vdGBgLCBwYXRocyBhcmUgcmVzb2x2ZWQgaW5zaWRlIHRoZSBj
aHJvb3QuCisKKyAgTGltaXRhdGlvbnM6CisKKyAgLSBgYC0tc2FuZGJveGBgIGNhbm5vdCBiZSBj
b21iaW5lZCB3aXRoIGBgLS1zY3JpcHQtc2VjdXJpdHkgMmBgIG9yCisgICAgaGlnaGVyLCBvciB3
aXRoIGBgLS1wbHVnaW5gYC4gVGhlIGRlZmF1bHQgYGAtLWRucy11cGRvd25gYCBjb21tYW5kCisg
ICAgc3RpbGwgd29ya3M6IGl0IGlzIHJ1biBieSBhIGhlbHBlciBwcm9jZXNzIHRoYXQgaXMgc3Rh
cnRlZCBiZWZvcmUgdGhlCisgICAgc2FuZGJveCBpcyBhcHBsaWVkIGFuZCBrZWVwcyB0aGUgb3Jp
Z2luYWwgcHJpdmlsZWdlcy4KKyAgLSBgYFNJR0hVUGBgIHJlLXJlYWRzIHRoZSBjb25maWd1cmF0
aW9uIGZpbGUsIGJ1dCBvbmx5IGZpbGVzIHRoYXQgd2VyZQorICAgIGFjY2Vzc2libGUgd2hlbiB0
aGUgc2FuZGJveCB3YXMgYXBwbGllZCBjYW4gYmUgb3BlbmVkLiBDb25maWd1cmF0aW9uCisgICAg
Y2hhbmdlcyB0aGF0IHJlZmVyIHRvIGZpbGVzIGluIG90aGVyIGRpcmVjdG9yaWVzIG5lZWQgYSBm
dWxsIHJlc3RhcnQuCisgIC0gSWYgYGAvZXRjL3Jlc29sdi5jb25mYGAgb3IgYGAvZXRjL2hvc3Rz
YGAgaXMgcmVwbGFjZWQgYnkgYSBuZXcgZmlsZQorICAgIHdoaWxlIE9wZW5WUE4gcnVucywgdGhl
IG5ldyBmaWxlIGNhbm5vdCBiZSByZWFkLiBXaGVuIHRoZSBmaWxlIGlzIGEKKyAgICBzeW1ib2xp
YyBsaW5rIHRvIGEgZmlsZSBvdXRzaWRlIGBgL2V0Y2BgLCBhcyB3aXRoIHN5c3RlbWQtcmVzb2x2
ZWQsCisgICAgdGhlIGRpcmVjdG9yeSBob2xkaW5nIHRoYXQgZmlsZSBpcyBtYWRlIHJlYWRhYmxl
IGluc3RlYWQsIHNvIHN1Y2gKKyAgICB1cGRhdGVzIGFyZSBwaWNrZWQgdXAuCisgIC0gSW50ZXJh
Y3RpdmUgcHJvbXB0cyBhZnRlciBpbml0aWFsaXphdGlvbiAoZS5nLiBgYC0tYXV0aC1yZXRyeQor
ICAgIGludGVyYWN0YGApIGNhbiB1c2UgdGhlIHN0YW5kYXJkIGlucHV0IHRoYXQgaXMgYWxyZWFk
eSBvcGVuLCBidXQKKyAgICBgYC9kZXYvdHR5YGAgaXMgbm90IGFjY2Vzc2libGUuCisKIC0tc2V0
Y29uIGNvbnRleHQKICAgQXBwbHkgU0VMaW51eCBgYGNvbnRleHRgYCBhZnRlciBpbml0aWFsaXph
dGlvbi4gVGhpcyBlc3NlbnRpYWxseQogICBwcm92aWRlcyB0aGUgYWJpbGl0eSB0byByZXN0cmlj
dCBPcGVuVlBOJ3MgcmlnaHRzIHRvIG9ubHkgbmV0d29yayBJL08KZGlmZiAtLWdpdCBhL3NyYy9v
cGVudnBuL01ha2VmaWxlLmFtIGIvc3JjL29wZW52cG4vTWFrZWZpbGUuYW0KaW5kZXggNGM4ZWRl
YTUuLmE0ZTVkMzgzIDEwMDY0NAotLS0gYS9zcmMvb3BlbnZwbi9NYWtlZmlsZS5hbQorKysgYi9z
cmMvb3BlbnZwbi9NYWtlZmlsZS5hbQpAQCAtMTMzLDYgKzEzMyw3IEBAIG9wZW52cG5fU09VUkNF
UyA9IFwKIAlyZXNvbHZlLmMgcmVzb2x2ZS5oIFwKIAlyb3V0ZS5jIHJvdXRlLmggXAogCXJ1bl9j
b21tYW5kLmMgcnVuX2NvbW1hbmQuaCBcCisJc2FuZGJveC5jIHNhbmRib3guaCBcCiAJc2NoZWR1
bGUuYyBzY2hlZHVsZS5oIFwKIAlzZXNzaW9uX2lkLmMgc2Vzc2lvbl9pZC5oIFwKIAlzaGFwZXIu
YyBzaGFwZXIuaCBcCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9kbnMuYyBiL3NyYy9vcGVudnBu
L2Rucy5jCmluZGV4IDE0NjdhYWVjLi5hZjcyYjdiMSAxMDA2NDQKLS0tIGEvc3JjL29wZW52cG4v
ZG5zLmMKKysrIGIvc3JjL29wZW52cG4vZG5zLmMKQEAgLTEwMTYsNiArMTAxNiwxNSBAQCBydW5f
dXBfZG93bl9jb21tYW5kKGJvb2wgdXAsIHN0cnVjdCBvcHRpb25zICpvLCBjb25zdCBzdHJ1Y3Qg
dHVudGFwICp0dCwKICAgICBtc2coTV9JTkZPLCAiZG5zICVzIGNvbW1hbmQgZXhpdGVkIHdpdGgg
c3RhdHVzICVkIiwgdXAgPyAidXAiIDogImRvd24iLCBzdGF0dXMpOwogfQogCit2b2lkCitkbnNf
dXBkb3duX3J1bm5lcl9zdGFydChzdHJ1Y3Qgb3B0aW9ucyAqbywgc3RydWN0IGRuc191cGRvd25f
cnVubmVyX2luZm8gKmR1cmkpCit7CisgICAgaWYgKG8tPmRuc19vcHRpb25zLnVwZG93biAmJiBk
dXJpLT5yZXF1aXJlZCAmJiBkdXJpLT5waWQgPCAxKQorICAgIHsKKyAgICAgICAgcnVuX3VwZG93
bl9ydW5uZXIobywgZHVyaSk7CisgICAgfQorfQorCiAjZW5kaWYgLyogX1dJTjMyICovCiAKIHZv
aWQKZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL2Rucy5oIGIvc3JjL29wZW52cG4vZG5zLmgKaW5k
ZXggMmMyMGIwZTcuLmFkZDhkNDZiIDEwMDY0NAotLS0gYS9zcmMvb3BlbnZwbi9kbnMuaAorKysg
Yi9zcmMvb3BlbnZwbi9kbnMuaApAQCAtMjAyLDYgKzIwMiwxOSBAQCB2b2lkIGRuc19vcHRpb25z
X3Bvc3Rwcm9jZXNzX3B1bGwoc3RydWN0IGRuc19vcHRpb25zICpvKTsKIHZvaWQgcnVuX2Ruc191
cF9kb3duKGJvb2wgdXAsIHN0cnVjdCBvcHRpb25zICpvLCBjb25zdCBzdHJ1Y3QgdHVudGFwICp0
dCwKICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBkbnNfdXBkb3duX3J1bm5lcl9pbmZvICpk
dXJpKTsKIAorI2lmICFkZWZpbmVkKF9XSU4zMikKKy8qKgorICogU3RhcnQgdGhlIHByaXZpbGVn
ZWQgZG5zLXVwZG93biBydW5uZXIgcHJvY2VzcyBub3csIGlmIG9uZSBpcyByZXF1aXJlZAorICog
YW5kIG5vdCBydW5uaW5nIHlldC4gIFVzZWQgYmVmb3JlIHRoZSBwcm9jZXNzIGRyb3BzIHByaXZp
bGVnZXMgb3IgZW50ZXJzCisgKiBhIHNhbmRib3gsIHNvIHRoYXQgdGhlIHJ1bm5lciBrZWVwcyB0
aGUgcmlnaHRzIGl0IG5lZWRzIHRvIGFwcGx5IGFuZAorICogcmV2ZXJ0IEROUyBzZXR0aW5ncyBm
b3IgdGhlIGxpZmV0aW1lIG9mIHRoZSBwcm9jZXNzLgorICoKKyAqIEBwYXJhbSAgIG8gICAgICAg
ICAgIFBvaW50ZXIgdG8gdGhlIHByb2dyYW0gb3B0aW9ucworICogQHBhcmFtICAgZHVyaSAgICAg
ICAgUG9pbnRlciB0byB0aGUgdXBkb3duIHJ1bm5lciBpbmZvIHN0cnVjdAorICovCit2b2lkIGRu
c191cGRvd25fcnVubmVyX3N0YXJ0KHN0cnVjdCBvcHRpb25zICpvLCBzdHJ1Y3QgZG5zX3VwZG93
bl9ydW5uZXJfaW5mbyAqZHVyaSk7CisjZW5kaWYKKwogLyoqCiAgKiBQcmludHMgY29uZmlndXJl
ZCBETlMgb3B0aW9ucy4KICAqCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9pbml0LmMgYi9zcmMv
b3BlbnZwbi9pbml0LmMKaW5kZXggZmRiMjZhYjUuLmE3MGE4NWM1IDEwMDY0NAotLS0gYS9zcmMv
b3BlbnZwbi9pbml0LmMKKysrIGIvc3JjL29wZW52cG4vaW5pdC5jCkBAIC0xMTQxLDYgKzExNDEs
MTYgQEAgZG9fdWlkX2dpZF9jaHJvb3Qoc3RydWN0IGNvbnRleHQgKmMsIGJvb2wgbm9fZGVsYXkp
CiAKICAgICBpZiAoYzAgJiYgIWMwLT51aWRfZ2lkX2Nocm9vdF9zZXQpCiAgICAgeworI2lmICFk
ZWZpbmVkKF9XSU4zMikKKyAgICAgICAgLyogU3RhcnQgdGhlIHByaXZpbGVnZWQgZG5zLXVwZG93
biBydW5uZXIgYmVmb3JlIGdpdmluZyB1cCBhbnkKKyAgICAgICAgICogcmlnaHRzLCBzbyB0aGF0
IEROUyBzZXR0aW5ncyBjYW4gYmUgcmV2ZXJ0ZWQgbGF0ZXIgZXZlbiBmcm9tCisgICAgICAgICAq
IGluc2lkZSB0aGUgc2FuZGJveC4gKi8KKyAgICAgICAgaWYgKG5vX2RlbGF5ICYmIGMtPm9wdGlv
bnMuc2FuZGJveCAhPSBTQU5EQk9YX05PTkUpCisgICAgICAgIHsKKyAgICAgICAgICAgIGRuc191
cGRvd25fcnVubmVyX3N0YXJ0KCZjLT5vcHRpb25zLCAmYy0+cGVyc2lzdC5kdXJpKTsKKyAgICAg
ICAgfQorI2VuZGlmCisKICAgICAgICAgLyogY2hyb290IGlmIHJlcXVlc3RlZCAqLwogICAgICAg
ICBpZiAoYy0+b3B0aW9ucy5jaHJvb3RfZGlyKQogICAgICAgICB7CkBAIC0xMTk1LDYgKzEyMDUs
MjAgQEAgZG9fdWlkX2dpZF9jaHJvb3Qoc3RydWN0IGNvbnRleHQgKmMsIGJvb2wgbm9fZGVsYXkp
CiAgICAgICAgIH0KICNlbmRpZgogCisgICAgICAgIC8qIFJlc3RyaWN0IGZpbGVzeXN0ZW0gYWNj
ZXNzIGxhc3QsIHNvIHRoYXQgaXQgY292ZXJzIHRoZSBzYW1lCisgICAgICAgICAqIHdpbmRvdyBh
cyB0aGUgcHJpdmlsZWdlIGRyb3AgYW5kIHBhdGhzIHJlc29sdmUgaW5zaWRlIGEgY2hyb290LiAq
LworICAgICAgICBpZiAoYy0+b3B0aW9ucy5zYW5kYm94ICE9IFNBTkRCT1hfTk9ORSkKKyAgICAg
ICAgeworICAgICAgICAgICAgaWYgKG5vX2RlbGF5KQorICAgICAgICAgICAgeworICAgICAgICAg
ICAgICAgIHNhbmRib3hfYXBwbHkoJmMtPm9wdGlvbnMpOworICAgICAgICAgICAgfQorICAgICAg
ICAgICAgZWxzZSBpZiAoYy0+Zmlyc3RfdGltZSkKKyAgICAgICAgICAgIHsKKyAgICAgICAgICAg
ICAgICBtc2coTV9JTkZPLCAiTk9URTogc2FuZGJveCAlcyIsIHdoeV9ub3QpOworICAgICAgICAg
ICAgfQorICAgICAgICB9CisKICAgICAgICAgLyogUHJpdmlsZWdlcyBhcmUgZ29pbmcgdG8gYmUg
ZHJvcHBlZCBieSBub3cgKGlmIHJlcXVlc3RlZCksIGJlIHN1cmUKICAgICAgICAgICogdG8gcHJl
dmVudCBhbnkgZnV0dXJlIHByaXZpbGVnZSBkcm9wcGluZyBhdHRlbXB0cyBmcm9tIG5vdyBvbi4K
ICAgICAgICAgICovCkBAIC0zNzc5LDggKzM4MDMsMTAgQEAgZG9faW5pdF9maXJzdF90aW1lKHN0
cnVjdCBjb250ZXh0ICpjKQogCiAgICAgICAgIGMwLT51aWRfZ2lkX3NwZWNpZmllZCA9IHVzZXJf
ZGVmaW5lZCB8fCBncm91cF9kZWZpbmVkOwogCi0gICAgICAgIC8qIGZvcmsgdGhlIGRucyBzY3Jp
cHQgcnVubmVyIHRvIHByZXNlcnZlIHJvb3Q/ICovCi0gICAgICAgIGMtPnBlcnNpc3QuZHVyaS5y
ZXF1aXJlZCA9IHVzZXJfZGVmaW5lZDsKKyAgICAgICAgLyogZm9yayB0aGUgZG5zIHNjcmlwdCBy
dW5uZXIgdG8gcHJlc2VydmUgcm9vdD8gV2l0aCAtLXNhbmRib3ggaXQKKyAgICAgICAgICogaXMg
YWx3YXlzIG5lZWRlZCwgYXMgdGhlIHNhbmRib3hlZCBwcm9jZXNzIGNhbm5vdCBydW4gdGhlCisg
ICAgICAgICAqIGRucy11cGRvd24gY29tbWFuZCBpdHNlbGYuICovCisgICAgICAgIGMtPnBlcnNp
c3QuZHVyaS5yZXF1aXJlZCA9IHVzZXJfZGVmaW5lZCB8fCBjLT5vcHRpb25zLnNhbmRib3ggIT0g
U0FOREJPWF9OT05FOwogCiAgICAgICAgIC8qIHBlcmZvcm0gcG9zdHBvbmVkIGNoZGlyIGlmIC0t
ZGFlbW9uICovCiAgICAgICAgIGlmIChjLT5kaWRfd2VfZGFlbW9uaXplICYmIGMtPm9wdGlvbnMu
Y2RfZGlyID09IE5VTEwpCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9vcHRpb25zLmMgYi9zcmMv
b3BlbnZwbi9vcHRpb25zLmMKaW5kZXggNjhkODA2MjguLjBiYjUwMzFhIDEwMDY0NAotLS0gYS9z
cmMvb3BlbnZwbi9vcHRpb25zLmMKKysrIGIvc3JjL29wZW52cG4vb3B0aW9ucy5jCkBAIC0zNTQs
NiArMzU0LDggQEAgc3RhdGljIGNvbnN0IGNoYXIgdXNhZ2VfbWVzc2FnZVtdID0KICNpZmRlZiBF
TkFCTEVfU0VMSU5VWAogICAgICItLXNldGNvbiBjb250ZXh0OiBBcHBseSB0aGlzIFNFTGludXgg
Y29udGV4dCBhZnRlciBpbml0aWFsaXphdGlvbi5cbiIKICNlbmRpZgorICAgICItLXNhbmRib3gg
dHlwZSAgOiBSZXN0cmljdCBmaWxlc3lzdGVtIGFjY2VzcyBhZnRlciBpbml0aWFsaXphdGlvbiB0
byB0aGVcbiIKKyAgICAiICAgICAgICAgICAgICAgICAgZmlsZXMgT3BlblZQTiBzdGlsbCBuZWVk
cy4gdHlwZTogbGFuZGxvY2sgKExpbnV4KVxuIgogICAgICItLWNkIGRpciAgICAgICAgOiBDaGFu
Z2UgdG8gdGhpcyBkaXJlY3RvcnkgYmVmb3JlIGluaXRpYWxpemF0aW9uLlxuIgogICAgICItLWRh
ZW1vbiBbbmFtZV0gOiBCZWNvbWUgYSBkYWVtb24gYWZ0ZXIgaW5pdGlhbGl6YXRpb24uXG4iCiAg
ICAgIiAgICAgICAgICAgICAgICAgIFRoZSBvcHRpb25hbCAnbmFtZScgcGFyYW1ldGVyIHdpbGwg
YmUgcGFzc2VkXG4iCkBAIC0yNTU5LDYgKzI1NjEsMjcgQEAgb3B0aW9uc19wb3N0cHJvY2Vzc192
ZXJpZnkoY29uc3Qgc3RydWN0IG9wdGlvbnMgKm8pCiAgICAgICAgICAgICBvLT5oYW5kc2hha2Vf
d2luZG93LCBvLT50bHNfdGltZW91dCk7CiAgICAgfQogCisgICAgaWYgKG8tPnNhbmRib3ggIT0g
U0FOREJPWF9OT05FKQorICAgIHsKKyAgICAgICAgLyogVXNlciBzY3JpcHRzIGFuZCBwbHVnaW5z
IHdvdWxkIHJ1biBpbnNpZGUgdGhlIHNhbmRib3gsIGFuZCB3aXRoCisgICAgICAgICAqIG5vX25l
d19wcml2cyBzZXQgc2V0dWlkIGhlbHBlcnMgbGlrZSBzdWRvIHN0b3Agd29ya2luZy4gUmVmdXNl
CisgICAgICAgICAqIHRoZSBjb21iaW5hdGlvbiBpbnN0ZWFkIG9mIGZhaWxpbmcgbGF0ZXIgYXQg
cnVudGltZS4gKi8KKyAgICAgICAgaWYgKHNjcmlwdF9zZWN1cml0eSgpID49IFNTRUNfU0NSSVBU
UykKKyAgICAgICAgeworICAgICAgICAgICAgbXNnKE1fVVNBR0UsICItLXNhbmRib3ggY2Fubm90
IGJlIGNvbWJpbmVkIHdpdGggLS1zY3JpcHQtc2VjdXJpdHkgMiBvciBoaWdoZXI7ICIKKyAgICAg
ICAgICAgICAgICAgICAgICAgICAidXNlci1kZWZpbmVkIHNjcmlwdHMgYXJlIG5vdCBzdXBwb3J0
ZWQgaW4gdGhlIHNhbmRib3ggeWV0Iik7CisgICAgICAgIH0KKyAgICAgICAgaWYgKG8tPnBsdWdp
bl9saXN0KQorICAgICAgICB7CisgICAgICAgICAgICBtc2coTV9VU0FHRSwgIi0tc2FuZGJveCBj
YW5ub3QgYmUgY29tYmluZWQgd2l0aCAtLXBsdWdpbiIpOworICAgICAgICB9CisjaWZkZWYgRU5B
QkxFX0lQUk9VVEUKKyAgICAgICAgbXNnKE1fVVNBR0UsICItLXNhbmRib3ggaXMgbm90IHN1cHBv
cnRlZCBieSBidWlsZHMgdGhhdCB1c2UgdGhlIGlwcm91dGUyIGJpbmFyeSAiCisgICAgICAgICAg
ICAgICAgICAgICAiKC0tZW5hYmxlLWlwcm91dGUyKSwgYXMgcm91dGUgYW5kIGFkZHJlc3MgY2hh
bmdlcyBvbiByZXN0YXJ0ICIKKyAgICAgICAgICAgICAgICAgICAgICJuZWVkIHRvIGV4ZWN1dGUg
aXQiKTsKKyNlbmRpZgorICAgIH0KKwogICAgIGlmIChkY29fZW5hYmxlZChvKSkKICAgICB7CiAg
ICAgICAgIGlmIChvLT5lbmFibGVfYzJjKQpAQCAtNDY2NSw2ICs0Njg4LDI1IEBAIGFkZF9vcHRp
b24oc3RydWN0IG9wdGlvbnMgKm9wdGlvbnMsIGNoYXIgKnBbXSwgYm9vbCBpc19pbmxpbmUsIGNv
bnN0IGNoYXIgKmZpbGUsCiAgICAgICAgIFZFUklGWV9QRVJNSVNTSU9OKE9QVF9QX0dFTkVSQUwp
OwogICAgICAgICBvcHRpb25zLT5jaHJvb3RfZGlyID0gcFsxXTsKICAgICB9CisgICAgZWxzZSBp
ZiAoc3RyZXEocFswXSwgInNhbmRib3giKSAmJiBwWzFdICYmICFwWzJdKQorICAgIHsKKyAgICAg
ICAgZW51bSBzYW5kYm94X3R5cGUgdHlwZTsKKworICAgICAgICBWRVJJRllfUEVSTUlTU0lPTihP
UFRfUF9HRU5FUkFMKTsKKyAgICAgICAgaWYgKCFzYW5kYm94X3BhcnNlX3R5cGUocFsxXSwgJnR5
cGUpKQorICAgICAgICB7CisgICAgICAgICAgICBtc2cobXNnbGV2ZWwsICItLXNhbmRib3g6IHVu
a25vd24gc2FuZGJveCB0eXBlICclcycsIHN1cHBvcnRlZCB0eXBlczogbGFuZGxvY2siLAorICAg
ICAgICAgICAgICAgIHBbMV0pOworICAgICAgICAgICAgZ290byBlcnI7CisgICAgICAgIH0KKyAg
ICAgICAgaWYgKCFzYW5kYm94X3R5cGVfc3VwcG9ydGVkKHR5cGUpKQorICAgICAgICB7CisgICAg
ICAgICAgICBtc2cobXNnbGV2ZWwsICItLXNhbmRib3ggJXMgaXMgbm90IHN1cHBvcnRlZCBvbiB0
aGlzIHBsYXRmb3JtIG9yIGJ5IHRoaXMgYnVpbGQiLAorICAgICAgICAgICAgICAgIHBbMV0pOwor
ICAgICAgICAgICAgZ290byBlcnI7CisgICAgICAgIH0KKyAgICAgICAgb3B0aW9ucy0+c2FuZGJv
eCA9IHR5cGU7CisgICAgfQogICAgIGVsc2UgaWYgKHN0cmVxKHBbMF0sICJjZCIpICYmIHBbMV0g
JiYgIXBbMl0pCiAgICAgewogICAgICAgICBWRVJJRllfUEVSTUlTU0lPTihPUFRfUF9HRU5FUkFM
KTsKZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL29wdGlvbnMuaCBiL3NyYy9vcGVudnBuL29wdGlv
bnMuaAppbmRleCAwMTEyYzVmYi4uNzcwMWVmYTYgMTAwNjQ0Ci0tLSBhL3NyYy9vcGVudnBuL29w
dGlvbnMuaAorKysgYi9zcmMvb3BlbnZwbi9vcHRpb25zLmgKQEAgLTQyLDYgKzQyLDcgQEAKICNp
bmNsdWRlICJjbGluYXQuaCIKICNpbmNsdWRlICJjcnlwdG9fYmFja2VuZC5oIgogI2luY2x1ZGUg
ImRucy5oIgorI2luY2x1ZGUgInNhbmRib3guaCIKIAogCiAvKgpAQCAtMzgyLDYgKzM4Myw3IEBA
IHN0cnVjdCBvcHRpb25zCiAgICAgY29uc3QgY2hhciAqZ3JvdXBuYW1lOwogICAgIGNvbnN0IGNo
YXIgKmNocm9vdF9kaXI7CiAgICAgY29uc3QgY2hhciAqY2RfZGlyOworICAgIGVudW0gc2FuZGJv
eF90eXBlIHNhbmRib3g7CiAjaWZkZWYgRU5BQkxFX1NFTElOVVgKICAgICBjaGFyICpzZWxpbnV4
X2NvbnRleHQ7CiAjZW5kaWYKZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL3NhbmRib3guYyBiL3Ny
Yy9vcGVudnBuL3NhbmRib3guYwpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMC4u
NTk2NmI4MzQKLS0tIC9kZXYvbnVsbAorKysgYi9zcmMvb3BlbnZwbi9zYW5kYm94LmMKQEAgLTAs
MCArMSw1NzAgQEAKKy8qCisgKiAgT3BlblZQTiAtLSBBbiBhcHBsaWNhdGlvbiB0byBzZWN1cmVs
eSB0dW5uZWwgSVAgbmV0d29ya3MKKyAqICAgICAgICAgICAgIG92ZXIgYSBzaW5nbGUgVENQL1VE
UCBwb3J0LCB3aXRoIHN1cHBvcnQgZm9yIFNTTC9UTFMtYmFzZWQKKyAqICAgICAgICAgICAgIHNl
c3Npb24gYXV0aGVudGljYXRpb24gYW5kIGtleSBleGNoYW5nZSwKKyAqICAgICAgICAgICAgIHBh
Y2tldCBlbmNyeXB0aW9uLCBwYWNrZXQgYXV0aGVudGljYXRpb24sIGFuZAorICogICAgICAgICAg
ICAgcGFja2V0IGNvbXByZXNzaW9uLgorICoKKyAqICBDb3B5cmlnaHQgKEMpIDIwMjYgUm9ic29u
IFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5jb20+CisgKgorICogIFRoaXMgcHJvZ3JhbSBp
cyBmcmVlIHNvZnR3YXJlOyB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cisg
KiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSB2
ZXJzaW9uIDIKKyAqICBhcyBwdWJsaXNoZWQgYnkgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
bi4KKyAqCisgKiAgVGhpcyBwcm9ncmFtIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQg
aXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0
IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklU
TkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZl
IHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYWxvbmcK
KyAqICB3aXRoIHRoaXMgcHJvZ3JhbTsgaWYgbm90LCBzZWUgPGh0dHBzOi8vd3d3LmdudS5vcmcv
bGljZW5zZXMvPi4KKyAqLworCisjaWZkZWYgSEFWRV9DT05GSUdfSAorI2luY2x1ZGUgImNvbmZp
Zy5oIgorI2VuZGlmCisKKyNpbmNsdWRlICJzeXNoZWFkLmgiCisKKyNpbmNsdWRlICJzYW5kYm94
LmgiCisjaW5jbHVkZSAiYnVmZmVyLmgiCisjaW5jbHVkZSAib3B0aW9ucy5oIgorCisjaW5jbHVk
ZSAibWVtZGJnLmgiCisKKyNpZiBkZWZpbmVkKFRBUkdFVF9MSU5VWCkgJiYgZGVmaW5lZChIQVZF
X0xJTlVYX0xBTkRMT0NLX0gpCisjaW5jbHVkZSA8bGludXgvbGFuZGxvY2suaD4KKyNpbmNsdWRl
IDxzeXMvcHJjdGwuaD4KKyNpbmNsdWRlIDxzeXMvc3lzY2FsbC5oPgorI2lmIGRlZmluZWQoX19O
Ul9sYW5kbG9ja19jcmVhdGVfcnVsZXNldCkgJiYgZGVmaW5lZChfX05SX2xhbmRsb2NrX2FkZF9y
dWxlKSBcCisgICAgJiYgZGVmaW5lZChfX05SX2xhbmRsb2NrX3Jlc3RyaWN0X3NlbGYpCisjZGVm
aW5lIEhBVkVfTEFORExPQ0sgMQorI2VuZGlmCisjZW5kaWYKKworYm9vbAorc2FuZGJveF9wYXJz
ZV90eXBlKGNvbnN0IGNoYXIgKm5hbWUsIGVudW0gc2FuZGJveF90eXBlICp0eXBlKQoreworICAg
IGlmIChzdHJlcShuYW1lLCAibGFuZGxvY2siKSkKKyAgICB7CisgICAgICAgICp0eXBlID0gU0FO
REJPWF9MQU5ETE9DSzsKKyAgICAgICAgcmV0dXJuIHRydWU7CisgICAgfQorICAgIHJldHVybiBm
YWxzZTsKK30KKworY29uc3QgY2hhciAqCitzYW5kYm94X3R5cGVfbmFtZShlbnVtIHNhbmRib3hf
dHlwZSB0eXBlKQoreworICAgIHN3aXRjaCAodHlwZSkKKyAgICB7CisgICAgICAgIGNhc2UgU0FO
REJPWF9MQU5ETE9DSzoKKyAgICAgICAgICAgIHJldHVybiAibGFuZGxvY2siOworCisgICAgICAg
IGNhc2UgU0FOREJPWF9OT05FOgorICAgICAgICBkZWZhdWx0OgorICAgICAgICAgICAgcmV0dXJu
ICJub25lIjsKKyAgICB9Cit9CisKK2Jvb2wKK3NhbmRib3hfdHlwZV9zdXBwb3J0ZWQoZW51bSBz
YW5kYm94X3R5cGUgdHlwZSkKK3sKKyAgICBzd2l0Y2ggKHR5cGUpCisgICAgeworICAgICAgICBj
YXNlIFNBTkRCT1hfTk9ORToKKyAgICAgICAgICAgIHJldHVybiB0cnVlOworCisgICAgICAgIGNh
c2UgU0FOREJPWF9MQU5ETE9DSzoKKyNpZmRlZiBIQVZFX0xBTkRMT0NLCisgICAgICAgICAgICBy
ZXR1cm4gdHJ1ZTsKKyNlbHNlCisgICAgICAgICAgICByZXR1cm4gZmFsc2U7CisjZW5kaWYKKwor
ICAgICAgICBkZWZhdWx0OgorICAgICAgICAgICAgcmV0dXJuIGZhbHNlOworICAgIH0KK30KKwor
I2lmZGVmIFRBUkdFVF9MSU5VWAorCitzdHJ1Y3Qgc2FuZGJveF9ydWxlcworc2FuZGJveF9ydWxl
c19uZXcodm9pZCkKK3sKKyAgICBzdHJ1Y3Qgc2FuZGJveF9ydWxlcyBydWxlcyA9IHsgLmdjID0g
Z2NfbmV3KCkgfTsKKyAgICByZXR1cm4gcnVsZXM7Cit9CisKK3ZvaWQKK3NhbmRib3hfcnVsZXNf
ZnJlZShzdHJ1Y3Qgc2FuZGJveF9ydWxlcyAqcnVsZXMpCit7CisgICAgZ2NfZnJlZSgmcnVsZXMt
PmdjKTsKKyAgICBydWxlcy0+cnVsZXMgPSBOVUxMOworICAgIHJ1bGVzLT5sZW4gPSAwOworICAg
IHJ1bGVzLT5jYXBhY2l0eSA9IDA7Cit9CisKK3ZvaWQKK3NhbmRib3hfcnVsZXNfYWRkKHN0cnVj
dCBzYW5kYm94X3J1bGVzICpydWxlcywgY29uc3QgY2hhciAqcGF0aCwgdW5zaWduZWQgaW50IGZs
YWdzKQoreworICAgIGlmICghcGF0aCkKKyAgICB7CisgICAgICAgIHJldHVybjsKKyAgICB9CisK
KyAgICBpZiAocnVsZXMtPmxlbiA9PSBydWxlcy0+Y2FwYWNpdHkpCisgICAgeworICAgICAgICBz
aXplX3QgY2FwYWNpdHkgPSBydWxlcy0+Y2FwYWNpdHkgPyBydWxlcy0+Y2FwYWNpdHkgKiAyIDog
MzI7CisgICAgICAgIHN0cnVjdCBzYW5kYm94X3J1bGUgKmdyb3duID0gZ2NfbWFsbG9jKGNhcGFj
aXR5ICogc2l6ZW9mKCpncm93biksIHRydWUsICZydWxlcy0+Z2MpOworICAgICAgICBpZiAocnVs
ZXMtPmxlbikKKyAgICAgICAgeworICAgICAgICAgICAgbWVtY3B5KGdyb3duLCBydWxlcy0+cnVs
ZXMsIHJ1bGVzLT5sZW4gKiBzaXplb2YoKmdyb3duKSk7CisgICAgICAgIH0KKyAgICAgICAgcnVs
ZXMtPnJ1bGVzID0gZ3Jvd247CisgICAgICAgIHJ1bGVzLT5jYXBhY2l0eSA9IGNhcGFjaXR5Owor
ICAgIH0KKworICAgIHJ1bGVzLT5ydWxlc1tydWxlcy0+bGVuXS5wYXRoID0gcGF0aDsKKyAgICBy
dWxlcy0+cnVsZXNbcnVsZXMtPmxlbl0uZmxhZ3MgPSBmbGFnczsKKyAgICBydWxlcy0+bGVuKys7
Cit9CisKKy8qKgorICogQWRkIGEgZmlsZSBuYW1lZCBieSBhbiBvcHRpb24sIHVubGVzcyBpdCB3
YXMgZ2l2ZW4gaW5saW5lIG9yIGFzICJzdGRpbiIKKyAqIChib3RoIGFyZSByZWFkIG9uY2UgYXQg
c3RhcnR1cCBhbmQgbmV2ZXIgYWdhaW4pLgorICovCitzdGF0aWMgdm9pZAorYWRkX29wdGlvbl9m
aWxlKHN0cnVjdCBzYW5kYm94X3J1bGVzICpydWxlcywgY29uc3QgY2hhciAqZmlsZSwgYm9vbCBp
c19pbmxpbmUsCisgICAgICAgICAgICAgICAgdW5zaWduZWQgaW50IGZsYWdzKQoreworICAgIGlm
IChmaWxlICYmICFpc19pbmxpbmUgJiYgIXN0cmVxKGZpbGUsICJzdGRpbiIpKQorICAgIHsKKyAg
ICAgICAgc2FuZGJveF9ydWxlc19hZGQocnVsZXMsIGZpbGUsIGZsYWdzKTsKKyAgICB9Cit9CisK
K3N0YXRpYyB2b2lkCithZGRfY29ubmVjdGlvbl9lbnRyeShzdHJ1Y3Qgc2FuZGJveF9ydWxlcyAq
cnVsZXMsIGNvbnN0IHN0cnVjdCBjb25uZWN0aW9uX2VudHJ5ICpjZSkKK3sKKyAgICAvKiB0bHMt
YXV0aC90bHMtY3J5cHQga2V5cyBhcmUgcmVhZCBhZ2FpbiBvbiBTSUdIVVAgKi8KKyAgICBhZGRf
b3B0aW9uX2ZpbGUocnVsZXMsIGNlLT50bHNfYXV0aF9maWxlLCBjZS0+dGxzX2F1dGhfZmlsZV9p
bmxpbmUsIFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywg
Y2UtPnRsc19jcnlwdF9maWxlLCBjZS0+dGxzX2NyeXB0X2ZpbGVfaW5saW5lLCBTQU5EQk9YX09Q
VElPTl9GSUxFKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIGNlLT50bHNfY3J5cHRfdjJf
ZmlsZSwgY2UtPnRsc19jcnlwdF92Ml9maWxlX2lubGluZSwgU0FOREJPWF9PUFRJT05fRklMRSk7
CisKKyAgICAvKiBwcm94eSBjcmVkZW50aWFscyBhcmUgcmVhZCBvbiBldmVyeSAocmUpY29ubmVj
dCAqLworICAgIGlmIChjZS0+aHR0cF9wcm94eV9vcHRpb25zKQorICAgIHsKKyAgICAgICAgY29u
c3Qgc3RydWN0IGh0dHBfcHJveHlfb3B0aW9ucyAqaHBvID0gY2UtPmh0dHBfcHJveHlfb3B0aW9u
czsKKyAgICAgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBocG8tPmF1dGhfZmlsZSwgZmFsc2Us
IFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworICAgICAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIGhw
by0+YXV0aF9maWxlX3VwLCBocG8tPmlubGluZV9jcmVkcywgU0FOREJPWF9PUFRJT05fRklMRSk7
CisgICAgfQorICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgY2UtPnNvY2tzX3Byb3h5X2F1dGhm
aWxlLCBmYWxzZSwgU0FOREJPWF9PUFRJT05fRklMRSk7Cit9CisKKy8qKgorICogU3lzdGVtIGZp
bGVzIGFuZCBkZXZpY2Ugbm9kZXMgT3BlblZQTiBvciB0aGUgQyBsaWJyYXJ5IG1heSBvcGVuIGFm
dGVyCisgKiBpbml0aWFsaXphdGlvbi4gIFNoYXJlZCBsaWJyYXJpZXMgYXJlIHJlYWRhYmxlIHNv
IHRoYXQgTlNTIG1vZHVsZXMgYW5kCisgKiBPcGVuU1NMIHByb3ZpZGVycyBjYW4gc3RpbGwgYmUg
bG9hZGVkIG9uIGZpcnN0IHVzZS4KKyAqLworc3RhdGljIGNvbnN0IHN0cnVjdCBzYW5kYm94X3J1
bGUgbGludXhfc3lzdGVtX3J1bGVzW10gPSB7CisgICAgLyogbmFtZSByZXNvbHV0aW9uLCBuZWVk
ZWQgdG8gcmUtcmVzb2x2ZSAtLXJlbW90ZSBvbiByZWNvbm5lY3QgKi8KKyAgICB7ICIvZXRjL3Jl
c29sdi5jb25mIiwgU0FOREJPWF9SRUFEIHwgU0FOREJPWF9SRVBMQUNFQUJMRSB9LAorICAgIHsg
Ii9ldGMvaG9zdHMiLCBTQU5EQk9YX1JFQUQgfCBTQU5EQk9YX1JFUExBQ0VBQkxFIH0sCisgICAg
eyAiL2V0Yy9uc3N3aXRjaC5jb25mIiwgU0FOREJPWF9SRUFEIH0sCisgICAgeyAiL2V0Yy9ob3N0
LmNvbmYiLCBTQU5EQk9YX1JFQUQgfSwKKyAgICB7ICIvZXRjL2dhaS5jb25mIiwgU0FOREJPWF9S
RUFEIH0sCisgICAgeyAiL2V0Yy9zZXJ2aWNlcyIsIFNBTkRCT1hfUkVBRCB9LAorICAgIC8qIHRp
bWUgem9uZSwgZm9yIGxvZyB0aW1lc3RhbXBzICovCisgICAgeyAiL2V0Yy9sb2NhbHRpbWUiLCBT
QU5EQk9YX1JFQUQgfSwKKyAgICB7ICIvdXNyL3NoYXJlL3pvbmVpbmZvIiwgU0FOREJPWF9SRUFE
IH0sCisgICAgLyogZHluYW1pYyBsb2FkZXIgYW5kIGxpYnJhcmllcyAqLworICAgIHsgIi9ldGMv
bGQuc28uY2FjaGUiLCBTQU5EQk9YX1JFQUQgfSwKKyAgICB7ICIvbGliIiwgU0FOREJPWF9SRUFE
IH0sCisgICAgeyAiL2xpYjY0IiwgU0FOREJPWF9SRUFEIH0sCisgICAgeyAiL3Vzci9saWIiLCBT
QU5EQk9YX1JFQUQgfSwKKyAgICB7ICIvdXNyL2xpYjY0IiwgU0FOREJPWF9SRUFEIH0sCisgICAg
LyogZGV2aWNlIG5vZGVzOyB0aGUgdHVuIGRldmljZSBpcyByZW9wZW5lZCBvbiByZXN0YXJ0cyB3
aXRob3V0CisgICAgICogLS1wZXJzaXN0LXR1biB3aGVuIHJ1bm5pbmcgYXMgcm9vdC4gIC9kZXYv
dHR5IGlzIGRlbGliZXJhdGVseSBub3QKKyAgICAgKiBpbmNsdWRlZCwgYXMgd3JpdGUgYW5kIGlv
Y3RsIGFjY2VzcyB0byB0aGUgY29udHJvbGxpbmcgdGVybWluYWwKKyAgICAgKiB3b3VsZCBhbGxv
dyBpbnB1dCBpbmplY3Rpb24gKFRJT0NTVEkpIG91dHNpZGUgdGhlIHNhbmRib3guICovCisgICAg
eyAiL2Rldi9udWxsIiwgU0FOREJPWF9ERVZJQ0UgfSwKKyAgICB7ICIvZGV2L3JhbmRvbSIsIFNB
TkRCT1hfUkVBRCB9LAorICAgIHsgIi9kZXYvdXJhbmRvbSIsIFNBTkRCT1hfUkVBRCB9LAorICAg
IHsgIi9kZXYvbmV0L3R1biIsIFNBTkRCT1hfREVWSUNFIH0sCisgICAgLyogY2hlY2tlZCBieSBE
Q08gd2hlbiBvcHRpb25zIGFyZSByZS1ldmFsdWF0ZWQgb24gU0lHSFVQICovCisgICAgeyAiL3N5
cy9tb2R1bGUvb3ZwbiIsIFNBTkRCT1hfUkVBRCB9LAorfTsKKwordm9pZAorc2FuZGJveF9idWls
ZF9ydWxlcyhjb25zdCBzdHJ1Y3Qgb3B0aW9ucyAqbywgc3RydWN0IHNhbmRib3hfcnVsZXMgKnJ1
bGVzKQoreworICAgIC8qIFNJR0hVUCByZS1yZWFkcyB0aGUgY29uZmlndXJhdGlvbiBmaWxlICov
CisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5jb25maWcsIGZhbHNlLCBTQU5EQk9YX09Q
VElPTl9GSUxFKTsKKworICAgIC8qIFRMUyBtYXRlcmlhbCwgcmVhZCBhZ2FpbiBvbiBTSUdIVVAg
Ki8KKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8tPmNhX2ZpbGUsIG8tPmNhX2ZpbGVfaW5s
aW5lLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8t
PmNhX3BhdGgsIGZhbHNlLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAgICBhZGRfb3B0aW9uX2Zp
bGUocnVsZXMsIG8tPmRoX2ZpbGUsIG8tPmRoX2ZpbGVfaW5saW5lLCBTQU5EQk9YX09QVElPTl9G
SUxFKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8tPmNlcnRfZmlsZSwgby0+Y2VydF9m
aWxlX2lubGluZSwgU0FOREJPWF9PUFRJT05fRklMRSk7CisgICAgYWRkX29wdGlvbl9maWxlKHJ1
bGVzLCBvLT5leHRyYV9jZXJ0c19maWxlLCBvLT5leHRyYV9jZXJ0c19maWxlX2lubGluZSwgU0FO
REJPWF9PUFRJT05fRklMRSk7CisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5wcml2X2tl
eV9maWxlLCBvLT5wcml2X2tleV9maWxlX2lubGluZSwgU0FOREJPWF9PUFRJT05fRklMRSk7Cisg
ICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5wa2NzMTJfZmlsZSwgby0+cGtjczEyX2ZpbGVf
aW5saW5lLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMs
IG8tPmtleV9wYXNzX2ZpbGUsIGZhbHNlLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAgICBhZGRf
b3B0aW9uX2ZpbGUocnVsZXMsIG8tPnRsc19hdXRoX2ZpbGUsIG8tPnRsc19hdXRoX2ZpbGVfaW5s
aW5lLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8t
PnRsc19jcnlwdF9maWxlLCBvLT50bHNfY3J5cHRfZmlsZV9pbmxpbmUsIFNBTkRCT1hfT1BUSU9O
X0ZJTEUpOworICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgby0+dGxzX2NyeXB0X3YyX2ZpbGUs
IG8tPnRsc19jcnlwdF92Ml9maWxlX2lubGluZSwgU0FOREJPWF9PUFRJT05fRklMRSk7CisKKyAg
ICAvKiB0aGUgQ1JMIGZpbGUgKG9yIGRpcmVjdG9yeSB3aXRoIC0tY3JsLXZlcmlmeSBkaXIpIGlz
IGNoZWNrZWQgZm9yCisgICAgICogY2hhbmdlcyBhbmQgcmVsb2FkZWQgZHVyaW5nIFRMUyBoYW5k
c2hha2VzICovCisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5jcmxfZmlsZSwgby0+Y3Js
X2ZpbGVfaW5saW5lLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKworICAgIC8qIGNyZWRlbnRpYWxz
IHJlYWQgb24gZXZlcnkgKHJlKWNvbm5lY3Qgb3IgcmVzdGFydCAqLworICAgIGFkZF9vcHRpb25f
ZmlsZShydWxlcywgby0+YXV0aF91c2VyX3Bhc3NfZmlsZSwgby0+YXV0aF91c2VyX3Bhc3NfZmls
ZV9pbmxpbmUsIFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworICAgIGFkZF9vcHRpb25fZmlsZShydWxl
cywgby0+YXV0aF90b2tlbl9zZWNyZXRfZmlsZSwgby0+YXV0aF90b2tlbl9zZWNyZXRfZmlsZV9p
bmxpbmUsCisgICAgICAgICAgICAgICAgICAgIFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworI2lmZGVm
IEVOQUJMRV9NQU5BR0VNRU5UCisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5tYW5hZ2Vt
ZW50X3VzZXJfcGFzcywgZmFsc2UsIFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworI2VuZGlmCisKKyAg
ICBpZiAoby0+Y29ubmVjdGlvbl9saXN0KQorICAgIHsKKyAgICAgICAgZm9yIChpbnQgaSA9IDA7
IGkgPCBvLT5jb25uZWN0aW9uX2xpc3QtPmxlbjsgKytpKQorICAgICAgICB7CisgICAgICAgICAg
ICBhZGRfY29ubmVjdGlvbl9lbnRyeShydWxlcywgby0+Y29ubmVjdGlvbl9saXN0LT5hcnJheVtp
XSk7CisgICAgICAgIH0KKyAgICB9CisgICAgZWxzZQorICAgIHsKKyAgICAgICAgYWRkX2Nvbm5l
Y3Rpb25fZW50cnkocnVsZXMsICZvLT5jZSk7CisgICAgfQorCisgICAgLyogc2VydmVyOiBwZXIt
Y2xpZW50IGNvbmZpZ3VyYXRpb24gZmlsZXMgYXJlIHJlYWQgb24gZWFjaCBjb25uZWN0ICovCisg
ICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5jbGllbnRfY29uZmlnX2RpciwgZmFsc2UsIFNB
TkRCT1hfT1BUSU9OX0ZJTEUpOworCisgICAgLyogZmlsZXMgcmV3cml0dGVuIHBlcmlvZGljYWxs
eSwgYW5kIHJlY3JlYXRlZCBvbiBTSUdIVVAgKi8KKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMs
IG8tPnN0YXR1c19maWxlLCBmYWxzZSwgU0FOREJPWF9SRUFEIHwgU0FOREJPWF9XUklURSk7Cisg
ICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5pZmNvbmZpZ19wb29sX3BlcnNpc3RfZmlsZW5h
bWUsIGZhbHNlLAorICAgICAgICAgICAgICAgICAgICBTQU5EQk9YX1JFQUQgfCBTQU5EQk9YX1dS
SVRFKTsKKworICAgIC8qIGRpcmVjdG9yaWVzIGluIHdoaWNoIE9wZW5WUE4gY3JlYXRlcyBhbmQg
cmVtb3ZlcyBmaWxlcyAqLworICAgIGFkZF9vcHRpb25fZmlsZShydWxlcywgby0+dG1wX2Rpciwg
ZmFsc2UsIFNBTkRCT1hfQ1JFQVRFKTsKKyAgICBhZGRfb3B0aW9uX2ZpbGUocnVsZXMsIG8tPnRs
c19leHBvcnRfcGVlcl9jZXJ0X2RpciwgZmFsc2UsIFNBTkRCT1hfQ1JFQVRFKTsKKyNpZiBQT1JU
X1NIQVJFCisgICAgYWRkX29wdGlvbl9maWxlKHJ1bGVzLCBvLT5wb3J0X3NoYXJlX2pvdXJuYWxf
ZGlyLCBmYWxzZSwgU0FOREJPWF9DUkVBVEUpOworI2VuZGlmCisKKyAgICBmb3IgKHNpemVfdCBp
ID0gMDsgaSA8IFNJWkUobGludXhfc3lzdGVtX3J1bGVzKTsgKytpKQorICAgIHsKKyAgICAgICAg
c2FuZGJveF9ydWxlc19hZGQocnVsZXMsIGxpbnV4X3N5c3RlbV9ydWxlc1tpXS5wYXRoLCBsaW51
eF9zeXN0ZW1fcnVsZXNbaV0uZmxhZ3MpOworICAgIH0KK30KKworI2lmZGVmIEhBVkVfTEFORExP
Q0sKKworLyoKKyAqIEFjY2VzcyByaWdodHMgYWRkZWQgYWZ0ZXIgTGFuZGxvY2sgQUJJIDEuICBU
aGVpciB2YWx1ZXMgYXJlIHBhcnQgb2YgdGhlCisgKiBrZXJuZWwgQUJJLCBzbyBkZWZpbmUgdGhl
bSB3aGVuIGJ1aWxkaW5nIHdpdGggb2xkZXIga2VybmVsIGhlYWRlcnM7IHRoZQorICogQUJJIHZl
cnNpb24gcmVwb3J0ZWQgYnkgdGhlIHJ1bm5pbmcga2VybmVsIGRlY2lkZXMgd2hpY2ggYXJlIHVz
ZWQuCisgKi8KKyNpZm5kZWYgTEFORExPQ0tfQUNDRVNTX0ZTX1JFRkVSCisjZGVmaW5lIExBTkRM
T0NLX0FDQ0VTU19GU19SRUZFUiAoMVVMTCA8PCAxMykKKyNlbmRpZgorI2lmbmRlZiBMQU5ETE9D
S19BQ0NFU1NfRlNfVFJVTkNBVEUKKyNkZWZpbmUgTEFORExPQ0tfQUNDRVNTX0ZTX1RSVU5DQVRF
ICgxVUxMIDw8IDE0KQorI2VuZGlmCisjaWZuZGVmIExBTkRMT0NLX0FDQ0VTU19GU19JT0NUTF9E
RVYKKyNkZWZpbmUgTEFORExPQ0tfQUNDRVNTX0ZTX0lPQ1RMX0RFViAoMVVMTCA8PCAxNSkKKyNl
bmRpZgorCitzdGF0aWMgaW5saW5lIGludAorbGFuZGxvY2tfY3JlYXRlX3J1bGVzZXQoY29uc3Qg
c3RydWN0IGxhbmRsb2NrX3J1bGVzZXRfYXR0ciAqYXR0ciwgc2l6ZV90IHNpemUsIHVpbnQzMl90
IGZsYWdzKQoreworICAgIHJldHVybiAoaW50KXN5c2NhbGwoX19OUl9sYW5kbG9ja19jcmVhdGVf
cnVsZXNldCwgYXR0ciwgc2l6ZSwgZmxhZ3MpOworfQorCitzdGF0aWMgaW5saW5lIGludAorbGFu
ZGxvY2tfYWRkX3J1bGUoaW50IHJ1bGVzZXRfZmQsIGVudW0gbGFuZGxvY2tfcnVsZV90eXBlIHR5
cGUsIGNvbnN0IHZvaWQgKmF0dHIsCisgICAgICAgICAgICAgICAgICB1aW50MzJfdCBmbGFncykK
K3sKKyAgICByZXR1cm4gKGludClzeXNjYWxsKF9fTlJfbGFuZGxvY2tfYWRkX3J1bGUsIHJ1bGVz
ZXRfZmQsIHR5cGUsIGF0dHIsIGZsYWdzKTsKK30KKworc3RhdGljIGlubGluZSBpbnQKK2xhbmRs
b2NrX3Jlc3RyaWN0X3NlbGYoaW50IHJ1bGVzZXRfZmQsIHVpbnQzMl90IGZsYWdzKQoreworICAg
IHJldHVybiAoaW50KXN5c2NhbGwoX19OUl9sYW5kbG9ja19yZXN0cmljdF9zZWxmLCBydWxlc2V0
X2ZkLCBmbGFncyk7Cit9CisKKy8qKgorICogQWxsIGZpbGVzeXN0ZW0gcmlnaHRzIGtub3duIHRv
IHRoZSBnaXZlbiBMYW5kbG9jayBBQkkgdmVyc2lvbi4gIEhhbmRsaW5nCisgKiBldmVyeSByaWdo
dCB3ZSBrbm93IG9mIG1lYW5zIGFueXRoaW5nIG5vdCBleHBsaWNpdGx5IGFsbG93ZWQgaXMgZGVu
aWVkLgorICovCitzdGF0aWMgdWludDY0X3QKK2xhbmRsb2NrX2hhbmRsZWRfZnMoaW50IGFiaSkK
K3sKKyAgICB1aW50NjRfdCBhY2Nlc3MgPSBMQU5ETE9DS19BQ0NFU1NfRlNfRVhFQ1VURSB8IExB
TkRMT0NLX0FDQ0VTU19GU19XUklURV9GSUxFCisgICAgICAgICAgICAgICAgICAgICAgfCBMQU5E
TE9DS19BQ0NFU1NfRlNfUkVBRF9GSUxFIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1JFQURfRElSCisg
ICAgICAgICAgICAgICAgICAgICAgfCBMQU5ETE9DS19BQ0NFU1NfRlNfUkVNT1ZFX0RJUiB8IExB
TkRMT0NLX0FDQ0VTU19GU19SRU1PVkVfRklMRQorICAgICAgICAgICAgICAgICAgICAgIHwgTEFO
RExPQ0tfQUNDRVNTX0ZTX01BS0VfQ0hBUiB8IExBTkRMT0NLX0FDQ0VTU19GU19NQUtFX0RJUgor
ICAgICAgICAgICAgICAgICAgICAgIHwgTEFORExPQ0tfQUNDRVNTX0ZTX01BS0VfUkVHIHwgTEFO
RExPQ0tfQUNDRVNTX0ZTX01BS0VfU09DSworICAgICAgICAgICAgICAgICAgICAgIHwgTEFORExP
Q0tfQUNDRVNTX0ZTX01BS0VfRklGTyB8IExBTkRMT0NLX0FDQ0VTU19GU19NQUtFX0JMT0NLCisg
ICAgICAgICAgICAgICAgICAgICAgfCBMQU5ETE9DS19BQ0NFU1NfRlNfTUFLRV9TWU07CisgICAg
aWYgKGFiaSA+PSAyKQorICAgIHsKKyAgICAgICAgYWNjZXNzIHw9IExBTkRMT0NLX0FDQ0VTU19G
U19SRUZFUjsKKyAgICB9CisgICAgaWYgKGFiaSA+PSAzKQorICAgIHsKKyAgICAgICAgYWNjZXNz
IHw9IExBTkRMT0NLX0FDQ0VTU19GU19UUlVOQ0FURTsKKyAgICB9CisgICAgaWYgKGFiaSA+PSA1
KQorICAgIHsKKyAgICAgICAgYWNjZXNzIHw9IExBTkRMT0NLX0FDQ0VTU19GU19JT0NUTF9ERVY7
CisgICAgfQorICAgIHJldHVybiBhY2Nlc3M7Cit9CisKKy8qKiBSaWdodHMgdGhhdCBMYW5kbG9j
ayBhY2NlcHRzIG9uIGEgcnVsZSBmb3IgYSBub24tZGlyZWN0b3J5ICovCitzdGF0aWMgdWludDY0
X3QKK2xhbmRsb2NrX2ZpbGVfcmlnaHRzKHZvaWQpCit7CisgICAgcmV0dXJuIExBTkRMT0NLX0FD
Q0VTU19GU19FWEVDVVRFIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1dSSVRFX0ZJTEUKKyAgICAgICAg
ICAgfCBMQU5ETE9DS19BQ0NFU1NfRlNfUkVBRF9GSUxFIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1RS
VU5DQVRFCisgICAgICAgICAgIHwgTEFORExPQ0tfQUNDRVNTX0ZTX0lPQ1RMX0RFVjsKK30KKwor
LyoqIE1hcCBhYnN0cmFjdCBzYW5kYm94IGZsYWdzIHRvIExhbmRsb2NrIGZpbGVzeXN0ZW0gcmln
aHRzICovCitzdGF0aWMgdWludDY0X3QKK2xhbmRsb2NrX3JpZ2h0cyh1bnNpZ25lZCBpbnQgZmxh
Z3MpCit7CisgICAgdWludDY0X3QgYWNjZXNzID0gMDsKKworICAgIGlmIChmbGFncyAmIFNBTkRC
T1hfUkVBRCkKKyAgICB7CisgICAgICAgIGFjY2VzcyB8PSBMQU5ETE9DS19BQ0NFU1NfRlNfUkVB
RF9GSUxFIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1JFQURfRElSOworICAgIH0KKyAgICBpZiAoZmxh
Z3MgJiBTQU5EQk9YX1dSSVRFKQorICAgIHsKKyAgICAgICAgYWNjZXNzIHw9IExBTkRMT0NLX0FD
Q0VTU19GU19XUklURV9GSUxFIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1RSVU5DQVRFOworICAgIH0K
KyAgICBpZiAoZmxhZ3MgJiBTQU5EQk9YX0NSRUFURSkKKyAgICB7CisgICAgICAgIGFjY2VzcyB8
PSBMQU5ETE9DS19BQ0NFU1NfRlNfUkVBRF9GSUxFIHwgTEFORExPQ0tfQUNDRVNTX0ZTX1JFQURf
RElSCisgICAgICAgICAgICAgICAgICB8IExBTkRMT0NLX0FDQ0VTU19GU19XUklURV9GSUxFIHwg
TEFORExPQ0tfQUNDRVNTX0ZTX1RSVU5DQVRFCisgICAgICAgICAgICAgICAgICB8IExBTkRMT0NL
X0FDQ0VTU19GU19NQUtFX1JFRyB8IExBTkRMT0NLX0FDQ0VTU19GU19SRU1PVkVfRklMRTsKKyAg
ICB9CisgICAgaWYgKGZsYWdzICYgU0FOREJPWF9ERVZJQ0UpCisgICAgeworICAgICAgICBhY2Nl
c3MgfD0gTEFORExPQ0tfQUNDRVNTX0ZTX1JFQURfRklMRSB8IExBTkRMT0NLX0FDQ0VTU19GU19X
UklURV9GSUxFCisgICAgICAgICAgICAgICAgICB8IExBTkRMT0NLX0FDQ0VTU19GU19UUlVOQ0FU
RSB8IExBTkRMT0NLX0FDQ0VTU19GU19JT0NUTF9ERVY7CisgICAgfQorICAgIHJldHVybiBhY2Nl
c3M7Cit9CisKKy8qKgorICogRm9yIGEgZmlsZSB0aGF0IG1heSBiZSByZXBsYWNlZCBieSByZW5h
bWUsIHJldHVybiB0aGUgZGlyZWN0b3J5IHRoYXQKKyAqIGhvbGRzIHRoZSByZWFsIGZpbGUgKGFm
dGVyIHJlc29sdmluZyBzeW1ib2xpYyBsaW5rcyksIHVubGVzcyB0aGF0IGlzCisgKiAvIG9yIC9l
dGM7IG90aGVyd2lzZSByZXR1cm4gXGMgcGF0aC4KKyAqLworc3RhdGljIGNvbnN0IGNoYXIgKgor
cmVwbGFjZWFibGVfdGFyZ2V0KGNvbnN0IGNoYXIgKnBhdGgsIGNoYXIgKmJ1Ziwgc2l6ZV90IHNp
emUpCit7CisgICAgY2hhciByZWFsW1BBVEhfTUFYXTsKKyAgICBpZiAoIXJlYWxwYXRoKHBhdGgs
IHJlYWwpKQorICAgIHsKKyAgICAgICAgcmV0dXJuIHBhdGg7CisgICAgfQorICAgIGNoYXIgKnNs
YXNoID0gc3RycmNocihyZWFsLCAnLycpOworICAgIGlmICghc2xhc2ggfHwgc2xhc2ggPT0gcmVh
bCkKKyAgICB7CisgICAgICAgIHJldHVybiBwYXRoOworICAgIH0KKyAgICAqc2xhc2ggPSAnXDAn
OworICAgIHNpemVfdCBsZW4gPSBzdHJsZW4ocmVhbCk7CisgICAgaWYgKHN0cmVxKHJlYWwsICIv
ZXRjIikgfHwgbGVuID49IHNpemUpCisgICAgeworICAgICAgICByZXR1cm4gcGF0aDsKKyAgICB9
CisgICAgbWVtY3B5KGJ1ZiwgcmVhbCwgbGVuICsgMSk7CisgICAgcmV0dXJuIGJ1ZjsKK30KKwor
LyoqCisgKiBPcGVuIFxjIHBhdGggd2l0aCBPX1BBVEggYW5kIHN0YXQgaXQuICBSZXR1cm4gdGhl
IGRlc2NyaXB0b3IsIG9yIC0xCisgKiBhZnRlciBsb2dnaW5nIHdoeSB0aGUgcGF0aCBpcyBza2lw
cGVkLgorICovCitzdGF0aWMgaW50CitvcGVuX3J1bGVfcGF0aChjb25zdCBjaGFyICpwYXRoLCBz
dHJ1Y3Qgc3RhdCAqc3QpCit7CisgICAgaW50IGZkID0gb3BlbihwYXRoLCBPX1BBVEggfCBPX0NM
T0VYRUMpOworICAgIGlmIChmZCA8IDApCisgICAgeworICAgICAgICBtc2coRF9MT1csICJTYW5k
Ym94OiBza2lwcGluZyAnJXMnOiAlcyIsIHBhdGgsIHN0cmVycm9yKGVycm5vKSk7CisgICAgICAg
IHJldHVybiAtMTsKKyAgICB9CisgICAgaWYgKGZzdGF0KGZkLCBzdCkgIT0gMCkKKyAgICB7Cisg
ICAgICAgIG1zZyhEX0xPVywgIlNhbmRib3g6IHNraXBwaW5nICclcyc6ICVzIiwgcGF0aCwgc3Ry
ZXJyb3IoZXJybm8pKTsKKyAgICAgICAgY2xvc2UoZmQpOworICAgICAgICByZXR1cm4gLTE7Cisg
ICAgfQorICAgIHJldHVybiBmZDsKK30KKworLyoqIEFkZCBvbmUgcnVsZSB0byB0aGUgcnVsZXNl
dCwgcmV0dXJuIHRydWUgaWYgaXQgd2FzIGFkZGVkICovCitzdGF0aWMgYm9vbAorbGFuZGxvY2tf
YWRkX3BhdGgoaW50IHJ1bGVzZXRfZmQsIGNvbnN0IHN0cnVjdCBzYW5kYm94X3J1bGUgKnJ1bGUs
IHVpbnQ2NF90IGhhbmRsZWQpCit7CisgICAgY2hhciBkaXJidWZbUEFUSF9NQVhdOworICAgIGNv
bnN0IGNoYXIgKnBhdGggPSBydWxlLT5wYXRoOworICAgIHN0cnVjdCBzdGF0IHN0OworCisgICAg
aW50IGZkID0gb3Blbl9ydWxlX3BhdGgocGF0aCwgJnN0KTsKKyAgICBpZiAoZmQgPCAwKQorICAg
IHsKKyAgICAgICAgcmV0dXJuIGZhbHNlOworICAgIH0KKworICAgIC8qIG9ubHkgZmlsZXMgY2Fu
IGJlIHJlcGxhY2VkOyBhIGRpcmVjdG9yeSBydWxlIGFscmVhZHkgY292ZXJzIG5ldyBmaWxlcyAq
LworICAgIGlmICgocnVsZS0+ZmxhZ3MgJiBTQU5EQk9YX1JFUExBQ0VBQkxFKSAmJiAhU19JU0RJ
UihzdC5zdF9tb2RlKSkKKyAgICB7CisgICAgICAgIGNvbnN0IGNoYXIgKmRpciA9IHJlcGxhY2Vh
YmxlX3RhcmdldChwYXRoLCBkaXJidWYsIHNpemVvZihkaXJidWYpKTsKKyAgICAgICAgaWYgKGRp
ciAhPSBwYXRoKQorICAgICAgICB7CisgICAgICAgICAgICBjbG9zZShmZCk7CisgICAgICAgICAg
ICBwYXRoID0gZGlyOworICAgICAgICAgICAgZmQgPSBvcGVuX3J1bGVfcGF0aChwYXRoLCAmc3Qp
OworICAgICAgICAgICAgaWYgKGZkIDwgMCkKKyAgICAgICAgICAgIHsKKyAgICAgICAgICAgICAg
ICByZXR1cm4gZmFsc2U7CisgICAgICAgICAgICB9CisgICAgICAgIH0KKyAgICB9CisKKyAgICBz
dHJ1Y3QgbGFuZGxvY2tfcGF0aF9iZW5lYXRoX2F0dHIgYXR0ciA9IHsKKyAgICAgICAgLmFsbG93
ZWRfYWNjZXNzID0gbGFuZGxvY2tfcmlnaHRzKHJ1bGUtPmZsYWdzKSAmIGhhbmRsZWQsCisgICAg
ICAgIC5wYXJlbnRfZmQgPSBmZCwKKyAgICB9OworICAgIGlmICghU19JU0RJUihzdC5zdF9tb2Rl
KSkKKyAgICB7CisgICAgICAgIGF0dHIuYWxsb3dlZF9hY2Nlc3MgJj0gbGFuZGxvY2tfZmlsZV9y
aWdodHMoKTsKKyAgICB9CisKKyAgICBib29sIGFkZGVkID0gZmFsc2U7CisgICAgaWYgKGF0dHIu
YWxsb3dlZF9hY2Nlc3MgPT0gMCkKKyAgICB7CisgICAgICAgIG1zZyhEX0xPVywgIlNhbmRib3g6
IHNraXBwaW5nICclcyc6IG5vIGFwcGxpY2FibGUgYWNjZXNzIHJpZ2h0cyIsIHBhdGgpOworICAg
IH0KKyAgICBlbHNlIGlmIChsYW5kbG9ja19hZGRfcnVsZShydWxlc2V0X2ZkLCBMQU5ETE9DS19S
VUxFX1BBVEhfQkVORUFUSCwgJmF0dHIsIDApICE9IDApCisgICAgeworICAgICAgICBtc2coRF9M
T1csICJTYW5kYm94OiBza2lwcGluZyAnJXMnOiBhZGRpbmcgTGFuZGxvY2sgcnVsZSBmYWlsZWQ6
ICVzIiwgcGF0aCwKKyAgICAgICAgICAgIHN0cmVycm9yKGVycm5vKSk7CisgICAgfQorICAgIGVs
c2UKKyAgICB7CisgICAgICAgIG1zZyhEX0xPVywgIlNhbmRib3g6IGFsbG93aW5nICclcycgKGZs
YWdzIDB4JXgpIiwgcGF0aCwgcnVsZS0+ZmxhZ3MpOworICAgICAgICBhZGRlZCA9IHRydWU7Cisg
ICAgfQorCisgICAgY2xvc2UoZmQpOworICAgIHJldHVybiBhZGRlZDsKK30KKworaW50CitzYW5k
Ym94X2xhbmRsb2NrX3Jlc3RyaWN0KGNvbnN0IHN0cnVjdCBzYW5kYm94X3J1bGVzICpydWxlcywg
bXNnbHZsX3QgbXNnbGV2ZWwpCit7CisgICAgaW50IGFiaSA9IGxhbmRsb2NrX2NyZWF0ZV9ydWxl
c2V0KE5VTEwsIDAsIExBTkRMT0NLX0NSRUFURV9SVUxFU0VUX1ZFUlNJT04pOworICAgIGlmIChh
YmkgPCAwKQorICAgIHsKKyAgICAgICAgbXNnKG1zZ2xldmVsLCAiU2FuZGJveDogTGFuZGxvY2sg
aXMgbm90IGF2YWlsYWJsZSBpbiB0aGUgcnVubmluZyBrZXJuZWwgKCVzKS4gIgorICAgICAgICAg
ICAgICAgICAgICAgICJJdCBuZWVkcyBMaW51eCA1LjEzIG9yIGxhdGVyIHdpdGggTGFuZGxvY2sg
ZW5hYmxlZCwgIgorICAgICAgICAgICAgICAgICAgICAgICJzZWUgdGhlIGxzbT0ga2VybmVsIHBh
cmFtZXRlci4iLAorICAgICAgICAgICAgc3RyZXJyb3IoZXJybm8pKTsKKyAgICAgICAgcmV0dXJu
IC0xOworICAgIH0KKworICAgIGNvbnN0IHVpbnQ2NF90IGhhbmRsZWQgPSBsYW5kbG9ja19oYW5k
bGVkX2ZzKGFiaSk7CisgICAgc3RydWN0IGxhbmRsb2NrX3J1bGVzZXRfYXR0ciBydWxlc2V0X2F0
dHIgPSB7CisgICAgICAgIC5oYW5kbGVkX2FjY2Vzc19mcyA9IGhhbmRsZWQsCisgICAgfTsKKwor
ICAgIGludCBydWxlc2V0X2ZkID0gbGFuZGxvY2tfY3JlYXRlX3J1bGVzZXQoJnJ1bGVzZXRfYXR0
ciwgc2l6ZW9mKHJ1bGVzZXRfYXR0ciksIDApOworICAgIGlmIChydWxlc2V0X2ZkIDwgMCkKKyAg
ICB7CisgICAgICAgIG1zZyhtc2dsZXZlbCwgIlNhbmRib3g6IGNyZWF0aW5nIExhbmRsb2NrIHJ1
bGVzZXQgZmFpbGVkOiAlcyIsIHN0cmVycm9yKGVycm5vKSk7CisgICAgICAgIHJldHVybiAtMTsK
KyAgICB9CisKKyAgICBzaXplX3QgYWRkZWQgPSAwOworICAgIGZvciAoc2l6ZV90IGkgPSAwOyBp
IDwgcnVsZXMtPmxlbjsgKytpKQorICAgIHsKKyAgICAgICAgaWYgKGxhbmRsb2NrX2FkZF9wYXRo
KHJ1bGVzZXRfZmQsICZydWxlcy0+cnVsZXNbaV0sIGhhbmRsZWQpKQorICAgICAgICB7CisgICAg
ICAgICAgICBhZGRlZCsrOworICAgICAgICB9CisgICAgfQorCisgICAgLyogcmVxdWlyZWQgZm9y
IGFuIHVucHJpdmlsZWdlZCBwcm9jZXNzOyBhbHNvIHN0b3BzIGFueSBjaGlsZCBmcm9tCisgICAg
ICogcmVnYWluaW5nIHByaXZpbGVnZXMgdGhyb3VnaCBzZXR1aWQgYmluYXJpZXMgKi8KKyAgICBp
ZiAocHJjdGwoUFJfU0VUX05PX05FV19QUklWUywgMSwgMCwgMCwgMCkgIT0gMCkKKyAgICB7Cisg
ICAgICAgIG1zZyhtc2dsZXZlbCwgIlNhbmRib3g6IHByY3RsKFBSX1NFVF9OT19ORVdfUFJJVlMp
IGZhaWxlZDogJXMiLCBzdHJlcnJvcihlcnJubykpOworICAgICAgICBjbG9zZShydWxlc2V0X2Zk
KTsKKyAgICAgICAgcmV0dXJuIC0xOworICAgIH0KKworICAgIGlmIChsYW5kbG9ja19yZXN0cmlj
dF9zZWxmKHJ1bGVzZXRfZmQsIDApICE9IDApCisgICAgeworICAgICAgICBtc2cobXNnbGV2ZWws
ICJTYW5kYm94OiBhcHBseWluZyBMYW5kbG9jayBydWxlc2V0IGZhaWxlZDogJXMiLCBzdHJlcnJv
cihlcnJubykpOworICAgICAgICBjbG9zZShydWxlc2V0X2ZkKTsKKyAgICAgICAgcmV0dXJuIC0x
OworICAgIH0KKworICAgIGNsb3NlKHJ1bGVzZXRfZmQpOworICAgIG1zZyhEX0xPVywgIlNhbmRi
b3g6ICV6dSBvZiAlenUgTGFuZGxvY2sgcnVsZXMgYWRkZWQiLCBhZGRlZCwgcnVsZXMtPmxlbik7
CisgICAgcmV0dXJuIGFiaTsKK30KKworI2Vsc2UgIC8qIGlmZGVmIEhBVkVfTEFORExPQ0sgKi8K
KworaW50CitzYW5kYm94X2xhbmRsb2NrX3Jlc3RyaWN0KGNvbnN0IHN0cnVjdCBzYW5kYm94X3J1
bGVzICpydWxlcywgbXNnbHZsX3QgbXNnbGV2ZWwpCit7CisgICAgKHZvaWQpcnVsZXM7CisgICAg
bXNnKG1zZ2xldmVsLCAiU2FuZGJveDogTGFuZGxvY2sgaXMgbm90IHN1cHBvcnRlZCBieSB0aGlz
IGJ1aWxkIG9mIE9wZW5WUE4iKTsKKyAgICByZXR1cm4gLTE7Cit9CisKKyNlbmRpZiAvKiBpZmRl
ZiBIQVZFX0xBTkRMT0NLICovCisKKyNlbmRpZiAvKiBpZmRlZiBUQVJHRVRfTElOVVggKi8KKwor
dm9pZAorc2FuZGJveF9hcHBseShjb25zdCBzdHJ1Y3Qgb3B0aW9ucyAqbykKK3sKKyAgICBzd2l0
Y2ggKG8tPnNhbmRib3gpCisgICAgeworICAgICAgICBjYXNlIFNBTkRCT1hfTk9ORToKKyAgICAg
ICAgICAgIGJyZWFrOworCisjaWZkZWYgSEFWRV9MQU5ETE9DSworICAgICAgICBjYXNlIFNBTkRC
T1hfTEFORExPQ0s6CisgICAgICAgIHsKKyAgICAgICAgICAgIHN0cnVjdCBzYW5kYm94X3J1bGVz
IHJ1bGVzID0gc2FuZGJveF9ydWxlc19uZXcoKTsKKyAgICAgICAgICAgIHNhbmRib3hfYnVpbGRf
cnVsZXMobywgJnJ1bGVzKTsKKyAgICAgICAgICAgIGludCBhYmkgPSBzYW5kYm94X2xhbmRsb2Nr
X3Jlc3RyaWN0KCZydWxlcywgTV9GQVRBTCk7CisgICAgICAgICAgICBtc2coTV9JTkZPLCAiU2Fu
ZGJveDogTGFuZGxvY2sgKEFCSSB2JWQpIGFwcGxpZWQsIGZpbGVzeXN0ZW0gYWNjZXNzIGlzICIK
KyAgICAgICAgICAgICAgICAgICAgICAgICJub3cgbGltaXRlZCB0byB0aGUgZmlsZXMgT3BlblZQ
TiBuZWVkcyIsCisgICAgICAgICAgICAgICAgYWJpKTsKKyAgICAgICAgICAgIHNhbmRib3hfcnVs
ZXNfZnJlZSgmcnVsZXMpOworICAgICAgICAgICAgYnJlYWs7CisgICAgICAgIH0KKyNlbmRpZgor
CisgICAgICAgIGRlZmF1bHQ6CisgICAgICAgICAgICBtc2coTV9GQVRBTCwgIlNhbmRib3g6ICcl
cycgaXMgbm90IHN1cHBvcnRlZCBieSB0aGlzIGJ1aWxkIG9mIE9wZW5WUE4iLAorICAgICAgICAg
ICAgICAgIHNhbmRib3hfdHlwZV9uYW1lKG8tPnNhbmRib3gpKTsKKyAgICAgICAgICAgIGJyZWFr
OworICAgIH0KK30KZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL3NhbmRib3guaCBiL3NyYy9vcGVu
dnBuL3NhbmRib3guaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMC4uMTJjZjgz
YzUKLS0tIC9kZXYvbnVsbAorKysgYi9zcmMvb3BlbnZwbi9zYW5kYm94LmgKQEAgLTAsMCArMSwx
NzIgQEAKKy8qCisgKiAgT3BlblZQTiAtLSBBbiBhcHBsaWNhdGlvbiB0byBzZWN1cmVseSB0dW5u
ZWwgSVAgbmV0d29ya3MKKyAqICAgICAgICAgICAgIG92ZXIgYSBzaW5nbGUgVENQL1VEUCBwb3J0
LCB3aXRoIHN1cHBvcnQgZm9yIFNTTC9UTFMtYmFzZWQKKyAqICAgICAgICAgICAgIHNlc3Npb24g
YXV0aGVudGljYXRpb24gYW5kIGtleSBleGNoYW5nZSwKKyAqICAgICAgICAgICAgIHBhY2tldCBl
bmNyeXB0aW9uLCBwYWNrZXQgYXV0aGVudGljYXRpb24sIGFuZAorICogICAgICAgICAgICAgcGFj
a2V0IGNvbXByZXNzaW9uLgorICoKKyAqICBDb3B5cmlnaHQgKEMpIDIwMjYgUm9ic29uIFBlcmVp
cmEgPHJvYnNvbmFwd29ya0BnbWFpbC5jb20+CisgKgorICogIFRoaXMgcHJvZ3JhbSBpcyBmcmVl
IHNvZnR3YXJlOyB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQg
dW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSB2ZXJzaW9u
IDIKKyAqICBhcyBwdWJsaXNoZWQgYnkgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbi4KKyAq
CisgKiAgVGhpcyBwcm9ncmFtIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2ls
bCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4g
dGhlIGltcGxpZWQgd2FycmFudHkgb2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBG
T1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2Vp
dmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYWxvbmcKKyAqICB3
aXRoIHRoaXMgcHJvZ3JhbTsgaWYgbm90LCBzZWUgPGh0dHBzOi8vd3d3LmdudS5vcmcvbGljZW5z
ZXMvPi4KKyAqLworCisvKioKKyAqIEBmaWxlCisgKiBPcHRpb25hbCBwcm9jZXNzIHNhbmRib3gg
KFxjIC0tc2FuZGJveCksIGFwcGxpZWQgb25jZSBhZnRlciBpbml0aWFsaXphdGlvbi4KKyAqCisg
KiBUaGUgc2FuZGJveCBpcyBzcGxpdCBpbnRvIHR3byBsYXllcnM6CisgKgorICogIC0gQSBwbGF0
Zm9ybSBpbmRlcGVuZGVudCBsaXN0IG9mIGZpbGVzeXN0ZW0gcnVsZXMgKHBhdGggKyBhYnN0cmFj
dAorICogICAgYWNjZXNzIGZsYWdzKSB0aGF0IGlzIGRlcml2ZWQgZnJvbSB0aGUgb3B0aW9ucyBp
biB1c2UuICBUaGlzIGlzIHdoYXQKKyAqICAgIE9wZW5WUE4gbWF5IHN0aWxsIG5lZWQgdG8gdG91
Y2ggYWZ0ZXIgaW5pdGlhbGl6YXRpb24sIGUuZy4gdG8gcmVsb2FkCisgKiAgICBhIENSTCwgcmUt
cmVhZCBrZXlzIG9uIFNJR1VTUjEgb3IgcmV3cml0ZSB0aGUgc3RhdHVzIGZpbGUuCisgKgorICog
IC0gQSBiYWNrZW5kIHRoYXQgdHVybnMgdGhpcyBsaXN0IGludG8gYW4gT1Mgc3BlY2lmaWMgcmVz
dHJpY3Rpb24uICBUaGUKKyAqICAgIG9ubHkgYmFja2VuZCBzbyBmYXIgaXMgTGFuZGxvY2sgb24g
TGludXg7IG90aGVycyAoZS5nLiBtYWNPUykgY2FuIGJlCisgKiAgICBhZGRlZCBhcyBmdXJ0aGVy
IHZhbHVlcyBvZiBlbnVtIHNhbmRib3hfdHlwZSB3aXRob3V0IG5ldyBvcHRpb25zLgorICovCisK
KyNpZm5kZWYgU0FOREJPWF9ICisjZGVmaW5lIFNBTkRCT1hfSAorCisjaW5jbHVkZSA8c3RkYm9v
bC5oPgorCisjaW5jbHVkZSAiYnVmZmVyLmgiCisjaW5jbHVkZSAiZXJyb3IuaCIKKworLyogb3B0
aW9ucy5oIGluY2x1ZGVzIHRoaXMgaGVhZGVyIGZvciBlbnVtIHNhbmRib3hfdHlwZSAqLworc3Ry
dWN0IG9wdGlvbnM7CisKKy8qKiBTYW5kYm94IGJhY2tlbmRzIHNlbGVjdGFibGUgd2l0aCAtLXNh
bmRib3ggKi8KK2VudW0gc2FuZGJveF90eXBlCit7CisgICAgU0FOREJPWF9OT05FID0gMCwKKyAg
ICBTQU5EQk9YX0xBTkRMT0NLLAorfTsKKworLyoqCisgKiBQYXJzZSB0aGUgYXJndW1lbnQgb2Yg
LS1zYW5kYm94LgorICoKKyAqIEBwYXJhbSBuYW1lICB0aGUgYmFja2VuZCBuYW1lIGdpdmVuIGJ5
IHRoZSB1c2VyCisgKiBAcGFyYW0gdHlwZSAgc2V0IHRvIHRoZSBtYXRjaGluZyBiYWNrZW5kIG9u
IHN1Y2Nlc3MKKyAqIEByZXR1cm4gICAgICB0cnVlIGlmIFxjIG5hbWUgaXMgYSBiYWNrZW5kIGtu
b3duIHRvIE9wZW5WUE4sIGV2ZW4gaWYgaXQgaXMKKyAqICAgICAgICAgICAgICBub3QgYXZhaWxh
YmxlIGluIHRoaXMgYnVpbGQgKHNlZSBzYW5kYm94X3R5cGVfc3VwcG9ydGVkKCkpCisgKi8KK2Jv
b2wgc2FuZGJveF9wYXJzZV90eXBlKGNvbnN0IGNoYXIgKm5hbWUsIGVudW0gc2FuZGJveF90eXBl
ICp0eXBlKTsKKworLyoqIFJldHVybiB0aGUgLS1zYW5kYm94IGFyZ3VtZW50IGZvciBhIGJhY2tl
bmQsIGZvciBsb2dnaW5nICovCitjb25zdCBjaGFyICpzYW5kYm94X3R5cGVfbmFtZShlbnVtIHNh
bmRib3hfdHlwZSB0eXBlKTsKKworLyoqIFJldHVybiB3aGV0aGVyIHRoaXMgYnVpbGQgY2FuIGFw
cGx5IHRoZSBnaXZlbiBiYWNrZW5kICovCitib29sIHNhbmRib3hfdHlwZV9zdXBwb3J0ZWQoZW51
bSBzYW5kYm94X3R5cGUgdHlwZSk7CisKKy8qKgorICogQXBwbHkgdGhlIHNhbmRib3ggc2VsZWN0
ZWQgd2l0aCAtLXNhbmRib3gsIGlmIGFueS4gIENhbGxlZCBvbmNlLCBhZnRlcgorICogdGhlIHVz
ZXIvZ3JvdXAgZHJvcCwgY2hyb290IGFuZCBTRUxpbnV4IGNvbnRleHQgc3dpdGNoLiAgQW55IGZh
aWx1cmUgaXMKKyAqIGZhdGFsOiB0aGUgdXNlciBleHBsaWNpdGx5IGFza2VkIGZvciB0aGUgc2Fu
ZGJveCwgc28gT3BlblZQTiBtdXN0IG5vdAorICogY29udGludWUgd2l0aG91dCBpdC4KKyAqCisg
KiBAcGFyYW0gbyAgdGhlIG9wdGlvbnMgaW4gdXNlCisgKi8KK3ZvaWQgc2FuZGJveF9hcHBseShj
b25zdCBzdHJ1Y3Qgb3B0aW9ucyAqbyk7CisKKy8qCisgKiBUaGUgcnVsZSBsaXN0IGlzIG9ubHkg
dXNlZCBieSB0aGUgTGFuZGxvY2sgYmFja2VuZCBzbyBmYXIsIHNvIGl0IGlzCisgKiBvbmx5IGJ1
aWx0IG9uIExpbnV4LiAgVGhlIGZsYWdzIGFyZSBrZXB0IGFic3RyYWN0IHNvIHRoYXQgdGhlIGxp
c3QgY2FuCisgKiBzZXJ2ZSBvdGhlciBiYWNrZW5kcyBvbmNlIHRoZXkgYXJlIGFkZGVkLgorICov
CisjaWZkZWYgVEFSR0VUX0xJTlVYCisKKy8qIEFic3RyYWN0IGFjY2VzcyBmbGFncyBvZiBhIHNh
bmRib3ggcnVsZSAqLworCisvKiogUmVhZCB0aGUgZmlsZSwgb3IgcmVhZCBhbGwgZmlsZXMgYW5k
IGxpc3QgYWxsIGRpcmVjdG9yaWVzIGJlbG93IGl0ICovCisjZGVmaW5lIFNBTkRCT1hfUkVBRCAg
ICAgICAgKDF1IDw8IDApCisvKiogV3JpdGUgdG8gKGFuZCB0cnVuY2F0ZSkgdGhlIGZpbGUsIG9y
IGFueSBleGlzdGluZyBmaWxlIGJlbG93IGl0ICovCisjZGVmaW5lIFNBTkRCT1hfV1JJVEUgICAg
ICAgKDF1IDw8IDEpCisvKiogQ3JlYXRlLCB3cml0ZSBhbmQgcmVtb3ZlIHJlZ3VsYXIgZmlsZXMg
YmVsb3cgdGhpcyBkaXJlY3RvcnkgKi8KKyNkZWZpbmUgU0FOREJPWF9DUkVBVEUgICAgICAoMXUg
PDwgMikKKy8qKiBSZWFkLCB3cml0ZSBhbmQgaW9jdGwoKSBvbiB0aGlzIGRldmljZSBub2RlICov
CisjZGVmaW5lIFNBTkRCT1hfREVWSUNFICAgICAgKDF1IDw8IDMpCisvKioKKyAqIFRoZSBmaWxl
IG1heSBiZSByZXBsYWNlZCBieSBhIG5ldyBvbmUgKHJlbmFtZSkgcmF0aGVyIHRoYW4gcmV3cml0
dGVuIGluCisgKiBwbGFjZSwgZS5nLiBhIHJlbmV3ZWQgQ1JMLCBhIGNvbmZpZ3VyYXRpb24gZmls
ZSBzYXZlZCBieSBhbiBlZGl0b3IsIG9yCisgKiAvZXRjL3Jlc29sdi5jb25mIG1hbmFnZWQgYnkg
c3lzdGVtZC1yZXNvbHZlZC4gIExhbmRsb2NrIHJ1bGVzIGFyZSBib3VuZAorICogdG8gaW5vZGVz
LCBzbyBhIHJ1bGUgZm9yIHRoZSBmaWxlIGl0c2VsZiB3b3VsZCBub3QgY292ZXIgaXRzIHN1Y2Nl
c3Nvci4KKyAqIEdyYW50IHRoZSBhY2Nlc3MgdG8gdGhlIGRpcmVjdG9yeSBob2xkaW5nIHRoZSBy
ZWFsIGZpbGUgaW5zdGVhZCwgdW5sZXNzCisgKiB0aGF0IGRpcmVjdG9yeSBpcyAvIG9yIC9ldGMu
ICBIYXMgbm8gZWZmZWN0IG9uIGRpcmVjdG9yaWVzLgorICovCisjZGVmaW5lIFNBTkRCT1hfUkVQ
TEFDRUFCTEUgKDF1IDw8IDQpCisKKy8qKgorICogQWNjZXNzIGZvciBmaWxlcyBuYW1lZCBieSBv
cHRpb25zLiAgVGhleSBhcmUgY29tbW9ubHkgdXBkYXRlZCBieQorICogd3JpdGluZyBhIG5ldyBm
aWxlIGFuZCByZW5hbWluZyBpdCBvdmVyIHRoZSBvbGQgb25lOiBhIHJlbmV3ZWQgQ1JMLAorICog
Y2VydGlmaWNhdGVzIHJlbmV3ZWQgYmVmb3JlIGEgU0lHSFVQLCBvciB0aGUgY29uZmlndXJhdGlv
biBmaWxlIHNhdmVkCisgKiBieSBhbiBlZGl0b3IuCisgKi8KKyNkZWZpbmUgU0FOREJPWF9PUFRJ
T05fRklMRSAoU0FOREJPWF9SRUFEIHwgU0FOREJPWF9SRVBMQUNFQUJMRSkKKworLyoqIE9uZSBw
YXRoIHRoZSBzYW5kYm94ZWQgcHJvY2VzcyBtYXkgc3RpbGwgYWNjZXNzICovCitzdHJ1Y3Qgc2Fu
ZGJveF9ydWxlCit7CisgICAgY29uc3QgY2hhciAqcGF0aDsKKyAgICB1bnNpZ25lZCBpbnQgZmxh
Z3M7Cit9OworCisvKiogQSBncm93YWJsZSBsaXN0IG9mIHNhbmRib3ggcnVsZXMgKi8KK3N0cnVj
dCBzYW5kYm94X3J1bGVzCit7CisgICAgc3RydWN0IHNhbmRib3hfcnVsZSAqcnVsZXM7CisgICAg
c2l6ZV90IGxlbjsKKyAgICBzaXplX3QgY2FwYWNpdHk7CisgICAgc3RydWN0IGdjX2FyZW5hIGdj
OyAvKio8IGhvbGRzIHRoZSBydWxlIGFycmF5LCBub3QgdGhlIHBhdGhzICovCit9OworCisvKiog
UmV0dXJuIGFuIGVtcHR5IHJ1bGUgbGlzdDsgcmVsZWFzZSBpdCB3aXRoIHNhbmRib3hfcnVsZXNf
ZnJlZSgpICovCitzdHJ1Y3Qgc2FuZGJveF9ydWxlcyBzYW5kYm94X3J1bGVzX25ldyh2b2lkKTsK
KworLyoqIEZyZWUgYSBydWxlIGxpc3QuICBUaGUgcGF0aHMgYXJlIG5vdCBvd25lZCBieSB0aGUg
bGlzdC4gKi8KK3ZvaWQgc2FuZGJveF9ydWxlc19mcmVlKHN0cnVjdCBzYW5kYm94X3J1bGVzICpy
dWxlcyk7CisKKy8qKgorICogQXBwZW5kIGEgcnVsZSB0byBhIHJ1bGUgbGlzdC4gIE5VTEwgcGF0
aHMgYXJlIGlnbm9yZWQuICBUaGUgcGF0aCBpcworICogbm90IGNvcGllZCBhbmQgbXVzdCBzdGF5
IHZhbGlkIGFzIGxvbmcgYXMgdGhlIGxpc3QgaXMgdXNlZC4KKyAqLwordm9pZCBzYW5kYm94X3J1
bGVzX2FkZChzdHJ1Y3Qgc2FuZGJveF9ydWxlcyAqcnVsZXMsIGNvbnN0IGNoYXIgKnBhdGgsIHVu
c2lnbmVkIGludCBmbGFncyk7CisKKy8qKgorICogQnVpbGQgdGhlIGxpc3Qgb2YgZmlsZXN5c3Rl
bSBydWxlcyBuZWVkZWQgYWZ0ZXIgaW5pdGlhbGl6YXRpb24gZm9yIHRoZQorICogZ2l2ZW4gb3B0
aW9uczogZmlsZXMgT3BlblZQTiByZS1yZWFkcyBvciByZXdyaXRlcywgcGx1cyB0aGUgc3lzdGVt
IGZpbGVzCisgKiBuZWVkZWQgZm9yIG5hbWUgcmVzb2x1dGlvbiwgdGltZSB6b25lcyBhbmQgZGV2
aWNlIG5vZGVzLgorICoKKyAqIElubGluZSBmaWxlcyBhbmQgdW5zZXQgb3B0aW9ucyBhcmUgc2tp
cHBlZC4gIFBhdGhzIGFyZSBub3QgY2hlY2tlZCBmb3IKKyAqIGV4aXN0ZW5jZSBoZXJlOyBtaXNz
aW5nIHBhdGhzIGFyZSBza2lwcGVkIHdoZW4gdGhlIHNhbmRib3ggaXMgYXBwbGllZC4KKyAqCisg
KiBAcGFyYW0gbyAgICAgIHRoZSBvcHRpb25zIGluIHVzZQorICogQHBhcmFtIHJ1bGVzICB0aGUg
bGlzdCB0byBhcHBlbmQgdG8KKyAqLwordm9pZCBzYW5kYm94X2J1aWxkX3J1bGVzKGNvbnN0IHN0
cnVjdCBvcHRpb25zICpvLCBzdHJ1Y3Qgc2FuZGJveF9ydWxlcyAqcnVsZXMpOworCisvKioKKyAq
IFJlc3RyaWN0IHRoZSBjYWxsaW5nIHByb2Nlc3Mgd2l0aCB0aGUgTGFuZGxvY2sgYmFja2VuZCBz
byB0aGF0IG9ubHkgdGhlCisgKiBnaXZlbiBydWxlcyBhcHBseS4gIFRoaXMgaXMgaXJyZXZlcnNp
YmxlIGFuZCBpbmhlcml0ZWQgYnkgY2hpbGQgcHJvY2Vzc2VzLgorICoKKyAqIEBwYXJhbSBydWxl
cyAgICAgdGhlIHJ1bGVzIHRvIGFsbG93CisgKiBAcGFyYW0gbXNnbGV2ZWwgIG1lc3NhZ2UgbGV2
ZWwgdXNlZCBmb3IgZmFpbHVyZXMKKyAqIEByZXR1cm4gICAgICAgICAgdGhlIExhbmRsb2NrIEFC
SSB2ZXJzaW9uIHVzZWQgKD49IDEpIG9uIHN1Y2Nlc3MsIG9yCisgKiAgICAgICAgICAgICAgICAg
IC0xIG9uIGZhaWx1cmUsIGFmdGVyIGxvZ2dpbmcgYXQgXGMgbXNnbGV2ZWwKKyAqLworaW50IHNh
bmRib3hfbGFuZGxvY2tfcmVzdHJpY3QoY29uc3Qgc3RydWN0IHNhbmRib3hfcnVsZXMgKnJ1bGVz
LCBtc2dsdmxfdCBtc2dsZXZlbCk7CisKKyNlbmRpZiAvKiBpZmRlZiBUQVJHRVRfTElOVVggKi8K
KworI2VuZGlmIC8qIFNBTkRCT1hfSCAqLwpkaWZmIC0tZ2l0IGEvdGVzdHMvdW5pdF90ZXN0cy9v
cGVudnBuL01ha2VmaWxlLmFtIGIvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFt
CmluZGV4IGRlNDk4ZDI2Li45ZTEzYzMzMiAxMDA2NDQKLS0tIGEvdGVzdHMvdW5pdF90ZXN0cy9v
cGVudnBuL01ha2VmaWxlLmFtCisrKyBiL3Rlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi9NYWtlZmls
ZS5hbQpAQCAtNDA1LDYgKzQwNSw3IEBAIG1pc2NfdGVzdGRyaXZlcl9DRkxBR1MgID0gXAogbWlz
Y190ZXN0ZHJpdmVyX0xERkxBR1MgPSBAVEVTVF9MREZMQUdTQAogCiBtaXNjX3Rlc3Rkcml2ZXJf
U09VUkNFUyA9IHRlc3RfbWlzYy5jIFwKKwl0ZXN0X3NhbmRib3guYyB0ZXN0X3NhbmRib3guaCBc
CiAJdGVzdF9zY2hlZHVsZS5jIHRlc3Rfc2NoZWR1bGUuaCBcCiAJbW9ja19tc2cuYyB0ZXN0X2Nv
bW1vbi5oICBcCiAJbW9ja19nZXRfcmFuZG9tLmMgXApAQCAtNDE2LDYgKzQxNyw3IEBAIG1pc2Nf
dGVzdGRyaXZlcl9TT1VSQ0VTID0gdGVzdF9taXNjLmMgXAogCSQodG9wX3NyY2Rpcikvc3JjL29w
ZW52cG4vcGxhdGZvcm0uYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9saXN0LmMgXAog
CSQodG9wX3NyY2Rpcikvc3JjL29wZW52cG4vb3RpbWUuYyBcCisJJCh0b3Bfc3JjZGlyKS9zcmMv
b3BlbnZwbi9zYW5kYm94LmMgXAogCSQodG9wX3NyY2Rpcikvc3JjL29wZW52cG4vc2NoZWR1bGUu
YyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9zaXBoYXNoLmMgXAogCSQodG9wX3NyY2Rp
cikvc3JjL29wZW52cG4vc2lwaGFzaF9yZWZlcmVuY2UuYyBcCmRpZmYgLS1naXQgYS90ZXN0cy91
bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMgYi90ZXN0cy91bml0X3Rlc3RzL29wZW52cG4v
dGVzdF9taXNjLmMKaW5kZXggYWVhNDBmMGUuLjY2ZWJhOTQ1IDEwMDY0NAotLS0gYS90ZXN0cy91
bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMKKysrIGIvdGVzdHMvdW5pdF90ZXN0cy9vcGVu
dnBuL3Rlc3RfbWlzYy5jCkBAIC00NSw2ICs0NSw3IEBACiAjaW5jbHVkZSAid2luMzItdXRpbC5o
IgogI2VuZGlmCiAjaW5jbHVkZSAidGVzdF9zY2hlZHVsZS5oIgorI2luY2x1ZGUgInRlc3Rfc2Fu
ZGJveC5oIgogCiBzdGF0aWMgdm9pZAogdGVzdF9jb21wYXRfbHpvX3N0cmluZyh2b2lkICoqc3Rh
dGUpCkBAIC01NjEsNyArNTYyLDE2IEBAIGNvbnN0IHN0cnVjdCBDTVVuaXRUZXN0IG1pc2NfdGVz
dHNbXSA9IHsKICAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3RfbGlzdCksCiAgICAgY21vY2thX3Vu
aXRfdGVzdCh0ZXN0X2F0b2lfdmFyaWFudHMpLAogICAgIGNtb2NrYV91bml0X3Rlc3Qoc2NoZWR1
bGVfdGVzdCksCi0gICAgY21vY2thX3VuaXRfdGVzdCh0ZXN0X3NpZF9oYXNoX2xpc3QpCisgICAg
Y21vY2thX3VuaXRfdGVzdCh0ZXN0X3NpZF9oYXNoX2xpc3QpLAorICAgIGNtb2NrYV91bml0X3Rl
c3QodGVzdF9zYW5kYm94X3BhcnNlX3R5cGUpLAorI2lmZGVmIFRBUkdFVF9MSU5VWAorICAgIGNt
b2NrYV91bml0X3Rlc3QodGVzdF9zYW5kYm94X3J1bGVzX2FkZF9ncm93cyksCisgICAgY21vY2th
X3VuaXRfdGVzdCh0ZXN0X3NhbmRib3hfYnVpbGRfcnVsZXNfZnJvbV9vcHRpb25zKSwKKyAgICBj
bW9ja2FfdW5pdF90ZXN0KHRlc3Rfc2FuZGJveF9idWlsZF9ydWxlc19zaW5nbGVfZW50cnkpLAor
I2lmZGVmIEhBVkVfTElOVVhfTEFORExPQ0tfSAorICAgIGNtb2NrYV91bml0X3Rlc3QodGVzdF9z
YW5kYm94X2xhbmRsb2NrX2VuZm9yY2VkKSwKKyNlbmRpZgorI2VuZGlmCiB9OwogCiBpbnQKZGlm
ZiAtLWdpdCBhL3Rlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi90ZXN0X3NhbmRib3guYyBiL3Rlc3Rz
L3VuaXRfdGVzdHMvb3BlbnZwbi90ZXN0X3NhbmRib3guYwpuZXcgZmlsZSBtb2RlIDEwMDY0NApp
bmRleCAwMDAwMDAwMC4uMzZjMWQ4OTYKLS0tIC9kZXYvbnVsbAorKysgYi90ZXN0cy91bml0X3Rl
c3RzL29wZW52cG4vdGVzdF9zYW5kYm94LmMKQEAgLTAsMCArMSw0MTQgQEAKKy8qCisgKiAgT3Bl
blZQTiAtLSBBbiBhcHBsaWNhdGlvbiB0byBzZWN1cmVseSB0dW5uZWwgSVAgbmV0d29ya3MKKyAq
ICAgICAgICAgICAgIG92ZXIgYSBzaW5nbGUgVURQIHBvcnQsIHdpdGggc3VwcG9ydCBmb3IgU1NM
L1RMUy1iYXNlZAorICogICAgICAgICAgICAgc2Vzc2lvbiBhdXRoZW50aWNhdGlvbiBhbmQga2V5
IGV4Y2hhbmdlLAorICogICAgICAgICAgICAgcGFja2V0IGVuY3J5cHRpb24sIHBhY2tldCBhdXRo
ZW50aWNhdGlvbiwgYW5kCisgKiAgICAgICAgICAgICBwYWNrZXQgY29tcHJlc3Npb24uCisgKgor
ICogIENvcHlyaWdodCAoQykgMjAyNiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWls
LmNvbT4KKyAqCisgKiAgVGhpcyBwcm9ncmFtIGlzIGZyZWUgc29mdHdhcmU7IHlvdSBjYW4gcmVk
aXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIHZlcnNpb24gMgorICogIGFzIHB1Ymxpc2hlZCBi
eSB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLgorICoKKyAqICBUaGlzIHByb2dyYW0gaXMg
ZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQg
V0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBv
ZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9T
RS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRh
aWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhbG9uZworICogIHdpdGggdGhpcyBwcm9ncmFtOyBpZiBu
b3QsIHNlZSA8aHR0cHM6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpZmRlZiBI
QVZFX0NPTkZJR19ICisjaW5jbHVkZSAiY29uZmlnLmgiCisjZW5kaWYKKworI2luY2x1ZGUgInN5
c2hlYWQuaCIKKworI2luY2x1ZGUgPHN0ZGlvLmg+CisjaW5jbHVkZSA8c3RkbGliLmg+CisjaW5j
bHVkZSA8c3RkYXJnLmg+CisjaW5jbHVkZSA8c3RyaW5nLmg+CisjaW5jbHVkZSA8c2V0am1wLmg+
CisjaW5jbHVkZSA8Y21vY2thLmg+CisKKyNpbmNsdWRlICJvcHRpb25zLmgiCisjaW5jbHVkZSAi
c2FuZGJveC5oIgorI2luY2x1ZGUgInRlc3Rfc2FuZGJveC5oIgorCisjaWZkZWYgVEFSR0VUX0xJ
TlVYCisjaW5jbHVkZSA8c3lzL3dhaXQuaD4KKyNlbmRpZgorCit2b2lkCit0ZXN0X3NhbmRib3hf
cGFyc2VfdHlwZSh2b2lkICoqc3RhdGUpCit7CisgICAgZW51bSBzYW5kYm94X3R5cGUgdHlwZSA9
IFNBTkRCT1hfTk9ORTsKKworICAgIGFzc2VydF90cnVlKHNhbmRib3hfcGFyc2VfdHlwZSgibGFu
ZGxvY2siLCAmdHlwZSkpOworICAgIGFzc2VydF9pbnRfZXF1YWwodHlwZSwgU0FOREJPWF9MQU5E
TE9DSyk7CisgICAgYXNzZXJ0X3N0cmluZ19lcXVhbChzYW5kYm94X3R5cGVfbmFtZSh0eXBlKSwg
ImxhbmRsb2NrIik7CisKKyAgICB0eXBlID0gU0FOREJPWF9OT05FOworICAgIGFzc2VydF9mYWxz
ZShzYW5kYm94X3BhcnNlX3R5cGUoIkxhbmRsb2NrIiwgJnR5cGUpKTsKKyAgICBhc3NlcnRfZmFs
c2Uoc2FuZGJveF9wYXJzZV90eXBlKCJzZWNjb21wIiwgJnR5cGUpKTsKKyAgICBhc3NlcnRfZmFs
c2Uoc2FuZGJveF9wYXJzZV90eXBlKCIiLCAmdHlwZSkpOworICAgIGFzc2VydF9pbnRfZXF1YWwo
dHlwZSwgU0FOREJPWF9OT05FKTsKKworICAgIGFzc2VydF90cnVlKHNhbmRib3hfdHlwZV9zdXBw
b3J0ZWQoU0FOREJPWF9OT05FKSk7CisjaWYgZGVmaW5lZChUQVJHRVRfTElOVVgpICYmIGRlZmlu
ZWQoSEFWRV9MSU5VWF9MQU5ETE9DS19IKQorICAgIGFzc2VydF90cnVlKHNhbmRib3hfdHlwZV9z
dXBwb3J0ZWQoU0FOREJPWF9MQU5ETE9DSykpOworI2Vsc2UKKyAgICBhc3NlcnRfZmFsc2Uoc2Fu
ZGJveF90eXBlX3N1cHBvcnRlZChTQU5EQk9YX0xBTkRMT0NLKSk7CisjZW5kaWYKK30KKworI2lm
ZGVmIFRBUkdFVF9MSU5VWAorCisvKiBSZXR1cm4gdGhlIGZsYWdzIG9mIHRoZSBmaXJzdCBydWxl
IGZvciBwYXRoLCBvciAtMSBpZiB0aGVyZSBpcyBub25lICovCitzdGF0aWMgaW50CitydWxlX2Zs
YWdzKGNvbnN0IHN0cnVjdCBzYW5kYm94X3J1bGVzICpydWxlcywgY29uc3QgY2hhciAqcGF0aCkK
K3sKKyAgICBmb3IgKHNpemVfdCBpID0gMDsgaSA8IHJ1bGVzLT5sZW47ICsraSkKKyAgICB7Cisg
ICAgICAgIGlmIChzdHJlcShydWxlcy0+cnVsZXNbaV0ucGF0aCwgcGF0aCkpCisgICAgICAgIHsK
KyAgICAgICAgICAgIHJldHVybiAoaW50KXJ1bGVzLT5ydWxlc1tpXS5mbGFnczsKKyAgICAgICAg
fQorICAgIH0KKyAgICByZXR1cm4gLTE7Cit9CisKK3ZvaWQKK3Rlc3Rfc2FuZGJveF9ydWxlc19h
ZGRfZ3Jvd3Modm9pZCAqKnN0YXRlKQoreworICAgIHN0cnVjdCBzYW5kYm94X3J1bGVzIHJ1bGVz
ID0gc2FuZGJveF9ydWxlc19uZXcoKTsKKyAgICBjaGFyIG5hbWVzWzEwMF1bMTZdOworCisgICAg
Zm9yICh1bnNpZ25lZCBpbnQgaSA9IDA7IGkgPCAxMDA7ICsraSkKKyAgICB7CisgICAgICAgIHNu
cHJpbnRmKG5hbWVzW2ldLCBzaXplb2YobmFtZXNbaV0pLCAiL3BhdGgvJXUiLCBpKTsKKyAgICAg
ICAgc2FuZGJveF9ydWxlc19hZGQoJnJ1bGVzLCBuYW1lc1tpXSwgaSk7CisgICAgfQorICAgIC8q
IE5VTEwgcGF0aHMgYXJlIGlnbm9yZWQgKi8KKyAgICBzYW5kYm94X3J1bGVzX2FkZCgmcnVsZXMs
IE5VTEwsIFNBTkRCT1hfUkVBRCk7CisKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVzLmxlbiwg
MTAwKTsKKyAgICBmb3IgKHVuc2lnbmVkIGludCBpID0gMDsgaSA8IDEwMDsgKytpKQorICAgIHsK
KyAgICAgICAgYXNzZXJ0X3N0cmluZ19lcXVhbChydWxlcy5ydWxlc1tpXS5wYXRoLCBuYW1lc1tp
XSk7CisgICAgICAgIGFzc2VydF9pbnRfZXF1YWwocnVsZXMucnVsZXNbaV0uZmxhZ3MsIGkpOwor
ICAgIH0KKworICAgIHNhbmRib3hfcnVsZXNfZnJlZSgmcnVsZXMpOworICAgIGFzc2VydF9udWxs
KHJ1bGVzLnJ1bGVzKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVzLmxlbiwgMCk7Cit9CisK
K3ZvaWQKK3Rlc3Rfc2FuZGJveF9idWlsZF9ydWxlc19mcm9tX29wdGlvbnModm9pZCAqKnN0YXRl
KQoreworICAgIHN0cnVjdCBvcHRpb25zIG87CisgICAgc3RydWN0IGNvbm5lY3Rpb25fZW50cnkg
Y2UxLCBjZTI7CisgICAgc3RydWN0IGNvbm5lY3Rpb25fZW50cnkgKmVudHJpZXNbMl0gPSB7ICZj
ZTEsICZjZTIgfTsKKyAgICBzdHJ1Y3QgY29ubmVjdGlvbl9saXN0IGxpc3QgPSB7IC5jYXBhY2l0
eSA9IDIsIC5sZW4gPSAyLCAuYXJyYXkgPSBlbnRyaWVzIH07CisgICAgc3RydWN0IGh0dHBfcHJv
eHlfb3B0aW9ucyBocG87CisgICAgc3RydWN0IHNhbmRib3hfcnVsZXMgcnVsZXMgPSBzYW5kYm94
X3J1bGVzX25ldygpOworCisgICAgQ0xFQVIobyk7CisgICAgQ0xFQVIoY2UxKTsKKyAgICBDTEVB
UihjZTIpOworICAgIENMRUFSKGhwbyk7CisKKyAgICBvLmNvbmZpZyA9ICIvZXRjL29wZW52cG4v
c2VydmVyLmNvbmYiOworICAgIG8uY2FfZmlsZSA9ICIvZXRjL29wZW52cG4vY2EuY3J0IjsKKyAg
ICBvLmNlcnRfZmlsZSA9ICIvZXRjL29wZW52cG4vc2VydmVyLmNydCI7CisgICAgby5wcml2X2tl
eV9maWxlID0gIi0tLS0tQkVHSU4gUFJJVkFURSBLRVktLS0tLSI7CisgICAgby5wcml2X2tleV9m
aWxlX2lubGluZSA9IHRydWU7CisgICAgby5jcmxfZmlsZSA9ICIvZXRjL29wZW52cG4vY3JsLnBl
bSI7CisgICAgby5hdXRoX3VzZXJfcGFzc19maWxlID0gInN0ZGluIjsKKyAgICBvLnN0YXR1c19m
aWxlID0gIi9ydW4vb3BlbnZwbi9zdGF0dXMubG9nIjsKKyAgICBvLmlmY29uZmlnX3Bvb2xfcGVy
c2lzdF9maWxlbmFtZSA9ICIvdmFyL2xpYi9vcGVudnBuL2lwcC50eHQiOworICAgIG8uY2xpZW50
X2NvbmZpZ19kaXIgPSAiL2V0Yy9vcGVudnBuL2NjZCI7CisgICAgby50bXBfZGlyID0gIi9ydW4v
b3BlbnZwbi90bXAiOworCisgICAgY2UxLnRsc19jcnlwdF9maWxlID0gIi9ldGMvb3BlbnZwbi90
Yy5rZXkiOworICAgIGNlMi50bHNfYXV0aF9maWxlID0gImlubGluZSB0bHMtYXV0aCBrZXkiOwor
ICAgIGNlMi50bHNfYXV0aF9maWxlX2lubGluZSA9IHRydWU7CisgICAgY2UyLmh0dHBfcHJveHlf
b3B0aW9ucyA9ICZocG87CisgICAgaHBvLmF1dGhfZmlsZSA9ICIvZXRjL29wZW52cG4vcHJveHkt
YXV0aCI7CisgICAgaHBvLmF1dGhfZmlsZV91cCA9ICJ1c2VyXG5wYXNzIjsKKyAgICBocG8uaW5s
aW5lX2NyZWRzID0gdHJ1ZTsKKyAgICBjZTIuc29ja3NfcHJveHlfYXV0aGZpbGUgPSAiL2V0Yy9v
cGVudnBuL3NvY2tzLWF1dGgiOworICAgIG8uY29ubmVjdGlvbl9saXN0ID0gJmxpc3Q7CisKKyAg
ICBzYW5kYm94X2J1aWxkX3J1bGVzKCZvLCAmcnVsZXMpOworCisgICAgYXNzZXJ0X2ludF9lcXVh
bChydWxlX2ZsYWdzKCZydWxlcywgIi9ldGMvb3BlbnZwbi9zZXJ2ZXIuY29uZiIpLCBTQU5EQk9Y
X09QVElPTl9GSUxFKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAi
L2V0Yy9vcGVudnBuL2NhLmNydCIpLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAgICBhc3NlcnRf
aW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAiL2V0Yy9vcGVudnBuL3NlcnZlci5jcnQiKSwg
U0FOREJPWF9PUFRJT05fRklMRSk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2ZsYWdzKCZy
dWxlcywgIi9ldGMvb3BlbnZwbi9jcmwucGVtIiksIFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworICAg
IGFzc2VydF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICIvZXRjL29wZW52cG4vY2NkIiks
IFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworICAgIGFzc2VydF9pbnRfZXF1YWwocnVsZV9mbGFncygm
cnVsZXMsICIvZXRjL29wZW52cG4vdGMua2V5IiksIFNBTkRCT1hfT1BUSU9OX0ZJTEUpOworICAg
IGFzc2VydF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICIvZXRjL29wZW52cG4vcHJveHkt
YXV0aCIpLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVf
ZmxhZ3MoJnJ1bGVzLCAiL2V0Yy9vcGVudnBuL3NvY2tzLWF1dGgiKSwgU0FOREJPWF9PUFRJT05f
RklMRSk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxlcywgIi9ydW4vb3Bl
bnZwbi9zdGF0dXMubG9nIiksCisgICAgICAgICAgICAgICAgICAgICBTQU5EQk9YX1JFQUQgfCBT
QU5EQk9YX1dSSVRFKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAi
L3Zhci9saWIvb3BlbnZwbi9pcHAudHh0IiksCisgICAgICAgICAgICAgICAgICAgICBTQU5EQk9Y
X1JFQUQgfCBTQU5EQk9YX1dSSVRFKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHJ1bGVfZmxhZ3Mo
JnJ1bGVzLCAiL3J1bi9vcGVudnBuL3RtcCIpLCBTQU5EQk9YX0NSRUFURSk7CisKKyAgICAvKiBp
bmxpbmUgbWF0ZXJpYWwgYW5kIHN0ZGluIGFyZSBuZXZlciByZS1yZWFkLCBzbyBuZXZlciBhbGxv
d2VkICovCisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxlcywgIi0tLS0tQkVH
SU4gUFJJVkFURSBLRVktLS0tLSIpLCAtMSk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2Zs
YWdzKCZydWxlcywgImlubGluZSB0bHMtYXV0aCBrZXkiKSwgLTEpOworICAgIGFzc2VydF9pbnRf
ZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICJ1c2VyXG5wYXNzIiksIC0xKTsKKyAgICBhc3NlcnRf
aW50X2VxdWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAic3RkaW4iKSwgLTEpOworCisgICAgZm9yIChz
aXplX3QgaSA9IDA7IGkgPCBydWxlcy5sZW47ICsraSkKKyAgICB7CisgICAgICAgIGFzc2VydF9u
b25fbnVsbChydWxlcy5ydWxlc1tpXS5wYXRoKTsKKyAgICB9CisKKyAgICBhc3NlcnRfaW50X2Vx
dWFsKHJ1bGVfZmxhZ3MoJnJ1bGVzLCAiL2V0Yy9yZXNvbHYuY29uZiIpLAorICAgICAgICAgICAg
ICAgICAgICAgU0FOREJPWF9SRUFEIHwgU0FOREJPWF9SRVBMQUNFQUJMRSk7CisgICAgYXNzZXJ0
X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxlcywgIi9kZXYvbmV0L3R1biIpLCBTQU5EQk9YX0RF
VklDRSk7CisgICAgLyogdGhlIGNvbnRyb2xsaW5nIHRlcm1pbmFsIG11c3QgbmV2ZXIgYmUgd3Jp
dGFibGUgKFRJT0NTVEkpICovCisgICAgYXNzZXJ0X2ludF9lcXVhbChydWxlX2ZsYWdzKCZydWxl
cywgIi9kZXYvdHR5IiksIC0xKTsKKworICAgIHNhbmRib3hfcnVsZXNfZnJlZSgmcnVsZXMpOwor
fQorCisvKiBXaXRob3V0IGEgY29ubmVjdGlvbiBsaXN0LCB0aGUgc2luZ2xlIGNvbm5lY3Rpb24g
ZW50cnkgaXMgdXNlZCAqLwordm9pZAordGVzdF9zYW5kYm94X2J1aWxkX3J1bGVzX3NpbmdsZV9l
bnRyeSh2b2lkICoqc3RhdGUpCit7CisgICAgc3RydWN0IG9wdGlvbnMgbzsKKyAgICBzdHJ1Y3Qg
c2FuZGJveF9ydWxlcyBydWxlcyA9IHNhbmRib3hfcnVsZXNfbmV3KCk7CisKKyAgICBDTEVBUihv
KTsKKyAgICBvLmNlLnRsc19jcnlwdF92Ml9maWxlID0gIi9ldGMvb3BlbnZwbi9jbGllbnQtdGMy
LmtleSI7CisgICAgc2FuZGJveF9idWlsZF9ydWxlcygmbywgJnJ1bGVzKTsKKworICAgIGFzc2Vy
dF9pbnRfZXF1YWwocnVsZV9mbGFncygmcnVsZXMsICIvZXRjL29wZW52cG4vY2xpZW50LXRjMi5r
ZXkiKSwgU0FOREJPWF9PUFRJT05fRklMRSk7CisgICAgc2FuZGJveF9ydWxlc19mcmVlKCZydWxl
cyk7Cit9CisKKyNpZmRlZiBIQVZFX0xJTlVYX0xBTkRMT0NLX0gKKworI2RlZmluZSBDSElMRF9T
S0lQIDc3CisKK3N0YXRpYyBjaGFyIHRtcGRpcls2NF07CisKK3N0YXRpYyB2b2lkCittYWtlX3Bh
dGgoY2hhciAqYnVmLCBzaXplX3Qgc2l6ZSwgY29uc3QgY2hhciAqbmFtZSkKK3sKKyAgICBzbnBy
aW50ZihidWYsIHNpemUsICIlcy8lcyIsIHRtcGRpciwgbmFtZSk7Cit9CisKK3N0YXRpYyB2b2lk
Cit3cml0ZV9maWxlKGNvbnN0IGNoYXIgKnBhdGgsIGNvbnN0IGNoYXIgKmNvbnRlbnQpCit7Cisg
ICAgRklMRSAqZnAgPSBmb3BlbihwYXRoLCAidyIpOworICAgIGFzc2VydF9ub25fbnVsbChmcCk7
CisgICAgYXNzZXJ0X3RydWUoZnB1dHMoY29udGVudCwgZnApID49IDApOworICAgIGludCByZXQg
PSBmY2xvc2UoZnApOworICAgIGFzc2VydF9pbnRfZXF1YWwocmV0LCAwKTsKK30KKworLyogUmV0
dXJuIDAgaWYgb3BlbiBzdWNjZWVkcywgb3RoZXJ3aXNlIGVycm5vICovCitzdGF0aWMgaW50Cit0
cnlfb3Blbihjb25zdCBjaGFyICpwYXRoLCBpbnQgZmxhZ3MpCit7CisgICAgaW50IGZkID0gb3Bl
bihwYXRoLCBmbGFncywgMDYwMCk7CisgICAgaWYgKGZkIDwgMCkKKyAgICB7CisgICAgICAgIHJl
dHVybiBlcnJubzsKKyAgICB9CisgICAgY2xvc2UoZmQpOworICAgIHJldHVybiAwOworfQorCisj
ZGVmaW5lIENISUxEX0NIRUNLKGNvbmQpICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorICAgIGRvICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IFwKKyAgICB7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcCisgICAgICAgIGlmICghKGNvbmQpKSAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgXAorICAgICAgICB7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFwKKyAgICAgICAgICAgIGZwcmlu
dGYoc3RkZXJyLCAiY2hpbGQgY2hlY2sgZmFpbGVkIGF0IGxpbmUgJWQ6ICVzXG4iLCBfX0xJTkVf
XywgI2NvbmQpOyBcCisgICAgICAgICAgICBfZXhpdCgxKTsgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXAorICAgICAgICB9ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIFwKKyAgICB9IHdoaWxlICgwKQorCisvKgorICogUnVucyBpbiBhIGZv
cmtlZCBjaGlsZDogcmVzdHJpY3QgdG8gdGhlIHRlc3QgcnVsZXMsIHRoZW4gY2hlY2sgdGhhdAor
ICogZXhhY3RseSB0aGUgYWxsb3dlZCBhY2Nlc3Mgd29ya3MuICBUaGUgcGFyZW50IHJlcGxhY2Vz
IGEgZmlsZSBiZXR3ZWVuCisgKiB0aGUgdHdvIHBpcGUgaGFuZHNoYWtlcyB0byBleGVyY2lzZSBT
QU5EQk9YX1JFUExBQ0VBQkxFLgorICovCitzdGF0aWMgdm9pZAorbGFuZGxvY2tfY2hpbGQoaW50
IHRvX3BhcmVudCwgaW50IGZyb21fcGFyZW50KQoreworICAgIHN0cnVjdCBzYW5kYm94X3J1bGVz
IHJ1bGVzID0gc2FuZGJveF9ydWxlc19uZXcoKTsKKyAgICBjaGFyIGFsbG93ZWRbMTI4XSwgZGVu
aWVkWzEyOF0sIHJ3ZGlyWzEyOF0sIG5ld2ZpbGVbMTI4XSwgb3V0c2lkZVsxMjhdLCBzdGF0dXNb
MTI4XTsKKyAgICBjaGFyIGxpbmtbMTI4XSwgcmVhbGZpbGVbMTI4XSwgY29uZlsxMjhdOworICAg
IGNoYXIgYyA9ICd4JzsKKworICAgIG1ha2VfcGF0aChhbGxvd2VkLCBzaXplb2YoYWxsb3dlZCks
ICJhbGxvd2VkLnR4dCIpOworICAgIG1ha2VfcGF0aChkZW5pZWQsIHNpemVvZihkZW5pZWQpLCAi
ZGVuaWVkLnR4dCIpOworICAgIG1ha2VfcGF0aChyd2Rpciwgc2l6ZW9mKHJ3ZGlyKSwgInJ3Iik7
CisgICAgbWFrZV9wYXRoKG5ld2ZpbGUsIHNpemVvZihuZXdmaWxlKSwgInJ3L25ldy50eHQiKTsK
KyAgICBtYWtlX3BhdGgob3V0c2lkZSwgc2l6ZW9mKG91dHNpZGUpLCAib3V0c2lkZS50eHQiKTsK
KyAgICBtYWtlX3BhdGgoc3RhdHVzLCBzaXplb2Yoc3RhdHVzKSwgInN0YXR1cy50eHQiKTsKKyAg
ICBtYWtlX3BhdGgobGluaywgc2l6ZW9mKGxpbmspLCAibGluay5jb25mIik7CisgICAgbWFrZV9w
YXRoKHJlYWxmaWxlLCBzaXplb2YocmVhbGZpbGUpLCAicmVhbC9yZXNvbHYuY29uZiIpOworICAg
IG1ha2VfcGF0aChjb25mLCBzaXplb2YoY29uZiksICJjb25mL3NlcnZlci5jb25mIik7CisKKyAg
ICBzYW5kYm94X3J1bGVzX2FkZCgmcnVsZXMsIGFsbG93ZWQsIFNBTkRCT1hfUkVBRCk7CisgICAg
c2FuZGJveF9ydWxlc19hZGQoJnJ1bGVzLCBjb25mLCBTQU5EQk9YX09QVElPTl9GSUxFKTsKKyAg
ICBzYW5kYm94X3J1bGVzX2FkZCgmcnVsZXMsIHN0YXR1cywgU0FOREJPWF9SRUFEIHwgU0FOREJP
WF9XUklURSk7CisgICAgc2FuZGJveF9ydWxlc19hZGQoJnJ1bGVzLCByd2RpciwgU0FOREJPWF9D
UkVBVEUpOworICAgIHNhbmRib3hfcnVsZXNfYWRkKCZydWxlcywgbGluaywgU0FOREJPWF9SRUFE
IHwgU0FOREJPWF9SRVBMQUNFQUJMRSk7CisgICAgc2FuZGJveF9ydWxlc19hZGQoJnJ1bGVzLCAi
L25vbmV4aXN0ZW50L3BhdGgvaXMvc2tpcHBlZCIsIFNBTkRCT1hfUkVBRCk7CisKKyAgICBpZiAo
c2FuZGJveF9sYW5kbG9ja19yZXN0cmljdCgmcnVsZXMsIE1fV0FSTikgPCAwKQorICAgIHsKKyAg
ICAgICAgX2V4aXQoQ0hJTERfU0tJUCk7CisgICAgfQorCisgICAgLyogcmVhZC1vbmx5IGZpbGU6
IHJlYWQgeWVzLCB3cml0ZSBubyAqLworICAgIENISUxEX0NIRUNLKHRyeV9vcGVuKGFsbG93ZWQs
IE9fUkRPTkxZKSA9PSAwKTsKKyAgICBDSElMRF9DSEVDSyh0cnlfb3BlbihhbGxvd2VkLCBPX1dS
T05MWSkgPT0gRUFDQ0VTKTsKKworICAgIC8qIHN0YXR1cy1saWtlIGZpbGU6IHJlYWQsIHdyaXRl
IGFuZCB0cnVuY2F0ZSAqLworICAgIENISUxEX0NIRUNLKHRyeV9vcGVuKHN0YXR1cywgT19SRFdS
IHwgT19UUlVOQykgPT0gMCk7CisKKyAgICAvKiBhbnl0aGluZyBub3QgbGlzdGVkIGlzIGRlbmll
ZCwgaW5jbHVkaW5nIGNyZWF0aW5nIG5ldyBmaWxlcyAqLworICAgIENISUxEX0NIRUNLKHRyeV9v
cGVuKGRlbmllZCwgT19SRE9OTFkpID09IEVBQ0NFUyk7CisgICAgQ0hJTERfQ0hFQ0sodHJ5X29w
ZW4ob3V0c2lkZSwgT19XUk9OTFkgfCBPX0NSRUFUKSA9PSBFQUNDRVMpOworICAgIENISUxEX0NI
RUNLKHRyeV9vcGVuKCIvZXRjL3Bhc3N3ZCIsIE9fUkRPTkxZKSA9PSBFQUNDRVMpOworCisgICAg
LyogY3JlYXRlIGFuZCByZW1vdmUgZmlsZXMgaW4gYSBTQU5EQk9YX0NSRUFURSBkaXJlY3Rvcnkg
Ki8KKyAgICBDSElMRF9DSEVDSyh0cnlfb3BlbihuZXdmaWxlLCBPX1dST05MWSB8IE9fQ1JFQVQp
ID09IDApOworICAgIENISUxEX0NIRUNLKHVubGluayhuZXdmaWxlKSA9PSAwKTsKKyAgICBDSElM
RF9DSEVDSyhta2RpcihuZXdmaWxlLCAwNzAwKSAhPSAwICYmIGVycm5vID09IEVBQ0NFUyk7CisK
KyAgICAvKiBleGVjdXRpbmcgYW55dGhpbmcgaXMgZGVuaWVkOyBpZiB0aGUgZXhlYyBkaWQgc3Vj
Y2VlZCwgdGhlIHNoZWxsCisgICAgICogZXhpdHMgd2l0aCAzIGFuZCB0aGUgcGFyZW50IHNlZXMg
dGhlIGZhaWx1cmUgKi8KKyAgICBleGVjbCgiL2Jpbi9zaCIsICJzaCIsICItYyIsICJleGl0IDMi
LCAoY2hhciAqKU5VTEwpOworICAgIENISUxEX0NIRUNLKGVycm5vID09IEVBQ0NFUyk7CisKKyAg
ICAvKiByZXBsYWNlYWJsZSBmaWxlcyAoYSBzeW1saW5rIHRvIGEgZmlsZSwgYW5kIGEgcGxhaW4g
ZmlsZSkgc3RheQorICAgICAqIHJlYWRhYmxlLCBidXQgbm90IHdyaXRhYmxlLCBhZnRlciBiZWlu
ZyByZXBsYWNlZCBieSByZW5hbWUgKi8KKyAgICBDSElMRF9DSEVDSyh0cnlfb3BlbihsaW5rLCBP
X1JET05MWSkgPT0gMCk7CisgICAgQ0hJTERfQ0hFQ0sodHJ5X29wZW4oY29uZiwgT19SRE9OTFkp
ID09IDApOworICAgIENISUxEX0NIRUNLKHdyaXRlKHRvX3BhcmVudCwgJmMsIDEpID09IDEpOwor
ICAgIENISUxEX0NIRUNLKHJlYWQoZnJvbV9wYXJlbnQsICZjLCAxKSA9PSAxKTsKKyAgICBDSElM
RF9DSEVDSyh0cnlfb3BlbihsaW5rLCBPX1JET05MWSkgPT0gMCk7CisgICAgQ0hJTERfQ0hFQ0so
dHJ5X29wZW4ocmVhbGZpbGUsIE9fV1JPTkxZKSA9PSBFQUNDRVMpOworICAgIENISUxEX0NIRUNL
KHRyeV9vcGVuKGNvbmYsIE9fUkRPTkxZKSA9PSAwKTsKKyAgICBDSElMRF9DSEVDSyh0cnlfb3Bl
bihjb25mLCBPX1dST05MWSkgPT0gRUFDQ0VTKTsKKworICAgIHNhbmRib3hfcnVsZXNfZnJlZSgm
cnVsZXMpOworICAgIF9leGl0KDApOworfQorCit2b2lkCit0ZXN0X3NhbmRib3hfbGFuZGxvY2tf
ZW5mb3JjZWQodm9pZCAqKnN0YXRlKQoreworICAgIGNoYXIgcGF0aFsxMjhdLCBwYXRoMlsxMjhd
OworICAgIGludCB0b19wYXJlbnRbMl0sIGZyb21fcGFyZW50WzJdOworICAgIGNoYXIgYzsKKwor
ICAgIGlmICghc2FuZGJveF90eXBlX3N1cHBvcnRlZChTQU5EQk9YX0xBTkRMT0NLKSkKKyAgICB7
CisgICAgICAgIHNraXAoKTsKKyAgICB9CisKKyAgICBzdHJjcHkodG1wZGlyLCAiL3RtcC9vdnBu
LXNhbmRib3gtWFhYWFhYIik7CisgICAgYXNzZXJ0X25vbl9udWxsKG1rZHRlbXAodG1wZGlyKSk7
CisKKyAgICBtYWtlX3BhdGgocGF0aCwgc2l6ZW9mKHBhdGgpLCAiYWxsb3dlZC50eHQiKTsKKyAg
ICB3cml0ZV9maWxlKHBhdGgsICJhbGxvd2VkXG4iKTsKKyAgICBtYWtlX3BhdGgocGF0aCwgc2l6
ZW9mKHBhdGgpLCAiZGVuaWVkLnR4dCIpOworICAgIHdyaXRlX2ZpbGUocGF0aCwgImRlbmllZFxu
Iik7CisgICAgbWFrZV9wYXRoKHBhdGgsIHNpemVvZihwYXRoKSwgInN0YXR1cy50eHQiKTsKKyAg
ICB3cml0ZV9maWxlKHBhdGgsICJzdGF0dXNcbiIpOworICAgIG1ha2VfcGF0aChwYXRoLCBzaXpl
b2YocGF0aCksICJydyIpOworICAgIGFzc2VydF9pbnRfZXF1YWwobWtkaXIocGF0aCwgMDcwMCks
IDApOworICAgIG1ha2VfcGF0aChwYXRoLCBzaXplb2YocGF0aCksICJyZWFsIik7CisgICAgYXNz
ZXJ0X2ludF9lcXVhbChta2RpcihwYXRoLCAwNzAwKSwgMCk7CisgICAgbWFrZV9wYXRoKHBhdGgs
IHNpemVvZihwYXRoKSwgInJlYWwvcmVzb2x2LmNvbmYiKTsKKyAgICB3cml0ZV9maWxlKHBhdGgs
ICJuYW1lc2VydmVyIDE5Mi4wLjIuMVxuIik7CisgICAgbWFrZV9wYXRoKHBhdGgyLCBzaXplb2Yo
cGF0aDIpLCAibGluay5jb25mIik7CisgICAgYXNzZXJ0X2ludF9lcXVhbChzeW1saW5rKHBhdGgs
IHBhdGgyKSwgMCk7CisgICAgbWFrZV9wYXRoKHBhdGgsIHNpemVvZihwYXRoKSwgImNvbmYiKTsK
KyAgICBhc3NlcnRfaW50X2VxdWFsKG1rZGlyKHBhdGgsIDA3MDApLCAwKTsKKyAgICBtYWtlX3Bh
dGgocGF0aCwgc2l6ZW9mKHBhdGgpLCAiY29uZi9zZXJ2ZXIuY29uZiIpOworICAgIHdyaXRlX2Zp
bGUocGF0aCwgInZlcmIgM1xuIik7CisKKyAgICBhc3NlcnRfaW50X2VxdWFsKHBpcGUodG9fcGFy
ZW50KSwgMCk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChwaXBlKGZyb21fcGFyZW50KSwgMCk7CisK
KyAgICBwaWRfdCBwaWQgPSBmb3JrKCk7CisgICAgYXNzZXJ0X3RydWUocGlkID49IDApOworICAg
IGlmIChwaWQgPT0gMCkKKyAgICB7CisgICAgICAgIGNsb3NlKHRvX3BhcmVudFswXSk7CisgICAg
ICAgIGNsb3NlKGZyb21fcGFyZW50WzFdKTsKKyAgICAgICAgbGFuZGxvY2tfY2hpbGQodG9fcGFy
ZW50WzFdLCBmcm9tX3BhcmVudFswXSk7CisgICAgfQorCisgICAgLyogY2xvc2Ugb3VyIGNvcGll
cyBvZiB0aGUgY2hpbGQncyBlbmRzLCBzbyB0aGF0IGEgcmVhZCByZXR1cm5zIEVPRgorICAgICAq
IGluc3RlYWQgb2YgYmxvY2tpbmcgaWYgdGhlIGNoaWxkIGV4aXRzIGVhcmx5ICovCisgICAgY2xv
c2UodG9fcGFyZW50WzFdKTsKKyAgICBjbG9zZShmcm9tX3BhcmVudFswXSk7CisKKyAgICAvKiBy
ZXBsYWNlIHJlYWwvcmVzb2x2LmNvbmYgd2l0aCBhIG5ldyBpbm9kZSwgbGlrZSBzeXN0ZW1kLXJl
c29sdmVkICovCisgICAgaW50IHJlcGxhY2VkID0gMDsKKyAgICBpZiAocmVhZCh0b19wYXJlbnRb
MF0sICZjLCAxKSA9PSAxKQorICAgIHsKKyAgICAgICAgbWFrZV9wYXRoKHBhdGgsIHNpemVvZihw
YXRoKSwgInJlYWwvcmVzb2x2LmNvbmYubmV3Iik7CisgICAgICAgIHdyaXRlX2ZpbGUocGF0aCwg
Im5hbWVzZXJ2ZXIgMTkyLjAuMi4yXG4iKTsKKyAgICAgICAgbWFrZV9wYXRoKHBhdGgyLCBzaXpl
b2YocGF0aDIpLCAicmVhbC9yZXNvbHYuY29uZiIpOworICAgICAgICByZXBsYWNlZCA9IHJlbmFt
ZShwYXRoLCBwYXRoMikgPT0gMDsKKworICAgICAgICAvKiBhbmQgdGhlIGNvbmZpZyBmaWxlLCBs
aWtlIGFuIGVkaXRvciBvciBzZWQgLWkgd291bGQgKi8KKyAgICAgICAgbWFrZV9wYXRoKHBhdGgs
IHNpemVvZihwYXRoKSwgImNvbmYvc2VydmVyLmNvbmYubmV3Iik7CisgICAgICAgIHdyaXRlX2Zp
bGUocGF0aCwgInZlcmIgNFxuIik7CisgICAgICAgIG1ha2VfcGF0aChwYXRoMiwgc2l6ZW9mKHBh
dGgyKSwgImNvbmYvc2VydmVyLmNvbmYiKTsKKyAgICAgICAgcmVwbGFjZWQgPSByZXBsYWNlZCAm
JiByZW5hbWUocGF0aCwgcGF0aDIpID09IDA7CisgICAgICAgIGFzc2VydF9pbnRfZXF1YWwod3Jp
dGUoZnJvbV9wYXJlbnRbMV0sICZjLCAxKSwgMSk7CisgICAgfQorCisgICAgaW50IHN0YXR1czsK
KyAgICBjbG9zZShmcm9tX3BhcmVudFsxXSk7CisgICAgYXNzZXJ0X2ludF9lcXVhbCh3YWl0cGlk
KHBpZCwgJnN0YXR1cywgMCksIHBpZCk7CisgICAgY2xvc2UodG9fcGFyZW50WzBdKTsKKworICAg
IC8qIGNsZWFuIHVwICovCisgICAgY29uc3QgY2hhciAqZmlsZXNbXSA9IHsgImFsbG93ZWQudHh0
IiwgImRlbmllZC50eHQiLCAic3RhdHVzLnR4dCIsICJsaW5rLmNvbmYiLAorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICJyZWFsL3Jlc29sdi5jb25mIiwgInJ3L25ldy50eHQiLCAiY29uZi9z
ZXJ2ZXIuY29uZiIgfTsKKyAgICBmb3IgKHNpemVfdCBpID0gMDsgaSA8IFNJWkUoZmlsZXMpOyAr
K2kpCisgICAgeworICAgICAgICBtYWtlX3BhdGgocGF0aCwgc2l6ZW9mKHBhdGgpLCBmaWxlc1tp
XSk7CisgICAgICAgIHVubGluayhwYXRoKTsKKyAgICB9CisgICAgbWFrZV9wYXRoKHBhdGgsIHNp
emVvZihwYXRoKSwgInJlYWwiKTsKKyAgICBybWRpcihwYXRoKTsKKyAgICBtYWtlX3BhdGgocGF0
aCwgc2l6ZW9mKHBhdGgpLCAiY29uZiIpOworICAgIHJtZGlyKHBhdGgpOworICAgIG1ha2VfcGF0
aChwYXRoLCBzaXplb2YocGF0aCksICJydyIpOworICAgIHJtZGlyKHBhdGgpOworICAgIHJtZGly
KHRtcGRpcik7CisKKyAgICBhc3NlcnRfdHJ1ZShXSUZFWElURUQoc3RhdHVzKSk7CisgICAgaWYg
KFdFWElUU1RBVFVTKHN0YXR1cykgPT0gQ0hJTERfU0tJUCkKKyAgICB7CisgICAgICAgIC8qIGtl
cm5lbCB3aXRob3V0IExhbmRsb2NrIHN1cHBvcnQgKi8KKyAgICAgICAgc2tpcCgpOworICAgIH0K
KyAgICBhc3NlcnRfaW50X2VxdWFsKFdFWElUU1RBVFVTKHN0YXR1cyksIDApOworICAgIGFzc2Vy
dF90cnVlKHJlcGxhY2VkKTsKK30KKyNlbmRpZiAvKiBpZmRlZiBIQVZFX0xJTlVYX0xBTkRMT0NL
X0ggKi8KKworI2VuZGlmIC8qIGlmZGVmIFRBUkdFVF9MSU5VWCAqLwpkaWZmIC0tZ2l0IGEvdGVz
dHMvdW5pdF90ZXN0cy9vcGVudnBuL3Rlc3Rfc2FuZGJveC5oIGIvdGVzdHMvdW5pdF90ZXN0cy9v
cGVudnBuL3Rlc3Rfc2FuZGJveC5oCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAw
Li5iMDk2NTBjYwotLS0gL2Rldi9udWxsCisrKyBiL3Rlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi90
ZXN0X3NhbmRib3guaApAQCAtMCwwICsxLDQzIEBACisvKgorICogIE9wZW5WUE4gLS0gQW4gYXBw
bGljYXRpb24gdG8gc2VjdXJlbHkgdHVubmVsIElQIG5ldHdvcmtzCisgKiAgICAgICAgICAgICBv
dmVyIGEgc2luZ2xlIFVEUCBwb3J0LCB3aXRoIHN1cHBvcnQgZm9yIFNTTC9UTFMtYmFzZWQKKyAq
ICAgICAgICAgICAgIHNlc3Npb24gYXV0aGVudGljYXRpb24gYW5kIGtleSBleGNoYW5nZSwKKyAq
ICAgICAgICAgICAgIHBhY2tldCBlbmNyeXB0aW9uLCBwYWNrZXQgYXV0aGVudGljYXRpb24sIGFu
ZAorICogICAgICAgICAgICAgcGFja2V0IGNvbXByZXNzaW9uLgorICoKKyAqICBDb3B5cmlnaHQg
KEMpIDIwMjYgUm9ic29uIFBlcmVpcmEgPHJvYnNvbmFwd29ya0BnbWFpbC5jb20+CisgKgorICog
IFRoaXMgcHJvZ3JhbSBpcyBmcmVlIHNvZnR3YXJlOyB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSB2ZXJzaW9uIDIKKyAqICBhcyBwdWJsaXNoZWQgYnkgdGhlIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbi4KKyAqCisgKiAgVGhpcyBwcm9ncmFtIGlzIGRpc3RyaWJ1dGVkIGlu
IHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdB
UlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKKyAqICBNRVJDSEFO
VEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCisg
KiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KKyAqCisgKiAg
WW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgYWxvbmcKKyAqICB3aXRoIHRoaXMgcHJvZ3JhbTsgaWYgbm90LCBzZWUgPGh0dHBz
Oi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaWZuZGVmIFRFU1RfU0FOREJPWF9I
CisjZGVmaW5lIFRFU1RfU0FOREJPWF9ICisKKy8qIC0tc2FuZGJveCB0ZXN0cywgcnVuIGJ5IHRo
ZSB0ZXN0X21pc2MgZHJpdmVyICovCisKK3ZvaWQgdGVzdF9zYW5kYm94X3BhcnNlX3R5cGUodm9p
ZCAqKnN0YXRlKTsKKworI2lmZGVmIFRBUkdFVF9MSU5VWAordm9pZCB0ZXN0X3NhbmRib3hfcnVs
ZXNfYWRkX2dyb3dzKHZvaWQgKipzdGF0ZSk7CisKK3ZvaWQgdGVzdF9zYW5kYm94X2J1aWxkX3J1
bGVzX2Zyb21fb3B0aW9ucyh2b2lkICoqc3RhdGUpOworCit2b2lkIHRlc3Rfc2FuZGJveF9idWls
ZF9ydWxlc19zaW5nbGVfZW50cnkodm9pZCAqKnN0YXRlKTsKKworI2lmZGVmIEhBVkVfTElOVVhf
TEFORExPQ0tfSAordm9pZCB0ZXN0X3NhbmRib3hfbGFuZGxvY2tfZW5mb3JjZWQodm9pZCAqKnN0
YXRlKTsKKworI2VuZGlmCisjZW5kaWYgLyogaWZkZWYgVEFSR0VUX0xJTlVYICovCisKKyNlbmRp
ZiAvKiBURVNUX1NBTkRCT1hfSCAqLwotLSAKMi40My4wCgo=
--0000000000001a4a0f066325598b
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--0000000000001a4a0f066325598b
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--0000000000001a4a0f066325598b--

