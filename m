Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21540606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ILf18VMr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=G9QiZmF3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lra1N765;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L2H7ukuw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4kjuepoTaCqip+BBGpEjPTPZjb6lwXXtw+yfhkumbHc=; b=ILf18VMr+/k5sYz0z1pUivpKPJ
	0FVuMOvu6FTWD7bjfJHvyiw3+Gx+XMwzvn4UO+syQXPbhDMUGJCTahoTFOUwLhPR93tW6gHF4X+ee
	d1G1aNz4lJBKtnuqCLHQ47rhMBf7tN5OHtmkQMI38zZEt8dbomc7rZ4WPsv4nmMtNAlw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xieGY-000000002iz-0Mjs;
	Tue, 29 Dec 2026 20:57:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xieGJ-000000002hQ-40Rq
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 20:57:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=PyLCX7tMsLtlb+DDqXpsWraK++Due19wRR3nsCJyN48=; b=G
 9QiZmF3lz8ocBSQBcVcTmPe7VtG/IjlMbFrU+NREcQv64Zvx89gxkjbGZDCZf3+jRngcSP5gOsaAB
 75NRB9IBwy3gbEPs1Q7rl80CsskG9RlOleN7L1PiEm7F3EbuMJAVu6zbFB0hYfZPWh4nbLNsKERVt
 AAsgKwemYip3DtAE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PyLCX7tMsLtlb+DDqXpsWraK++Due19wRR3nsCJyN48=; b=lra1N765e8COHPTjZnVTignHy+
 b/LcMtm/pLhJMAz59x02rkpIrfUAnrfwQfuxz24wRPHXqQlbfTUoJAdEfkApDF6z7iQ17sr0FmRBc
 WuIHvpPZdbxhu5wbcExfvRvOScY2I9fQ4v6ndFwJIPW4csq/YJoTMWhjltwjUt1wiFOM=;
Received: from mail-ed1-f50.google.com ([209.85.208.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xieGE-0000000066p-1Tfg for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 20:57:36 +0000
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso8903971a12.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 12:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798577848; cv=none;
 d=google.com; s=arc-20260327;
 b=Pqs0wnqH0UEKcTLRGYwSyZLHuvXwxdOmH1svtfQt7zH56I4cSuE+1d6sx/yDEA3eeS
 kyapbKcmUv+aqLM74wkDxI3KfcvfRyYbqYy159NeGAKhbxlPGMsZtS5tnpiVxwLHheut
 MqUD7HyKnUv8HyelpmiXfGfck0EPE7DMkEJ3pkIoKJt8jZY0MuSkgOAzZzuh68Kchjmm
 jRFnKxa+Ul5RHWXyqJskBB7z7bibyiaAGBeU/tgYLTyiQvyx9WHyWTgd53kimOvhyquw
 pB0p83aguiUjXs73UtN6uzOcbu92pxvnNdhZj8vOdCwPmwQ4gHwCwzzbMz4jmb06WTOo
 kTmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=PyLCX7tMsLtlb+DDqXpsWraK++Due19wRR3nsCJyN48=;
 fh=D3P/fcWLoOzIdcuAVEkvDmBWvYXtPIckBT7hBp7YjQg=;
 b=EyGUHGQufxvElwIOq8LbW1qyIfUCPXCWpdEryFEF6i720PiKfw7GPLsb1YATocg/80
 I9mOx5UNnAfW4PIBiWqz+TyFt51zukEQHMNTmEOoq9t2qwTSgmq0K4fBvDYa1dvxhtbC
 Xu8AN794G4gTRu7JglwcCwltukoycBfbstnOBdL9BvrWZKShgyAnbHR5J+KWbpKXepEq
 5CoSK9KWv751KHNlynjHGxayQ1MGxHQ3qdvxKtV/sijj+ipZdA3+k0QG05z1spSrOo5M
 zdGdfF2oaUYpTwn+sSA46Alc6dFJGdQcSEUmrWPliSsb274GGP6sEqQHxCbY+xPh5KFC
 r+yg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798577848; x=1799182648; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PyLCX7tMsLtlb+DDqXpsWraK++Due19wRR3nsCJyN48=;
 b=L2H7ukuwBpWNVZuPvtv/pgV0A9ZHeCxmW01hgk1NVyfP65stcauVlC860FagWFOZID
 +Lh+imqTfP/QWN+CS0D5xFtmQ9QmhxM9PieS/oIwWhNR7OwsLfHbM5XPU0iqLBwFu6tq
 z7aZrZOzUkhXNrfIhrilFg2uSKzEd3iaFfgS5c3/GGb11MHPylJQOolJhaHmcMNoz2cK
 IvtgFN4HgITBNctlhUq5QD26MBy0XnJdy0ZJiKW2aitUTuFKGvUBiZuZDrd0CdwJx7M/
 Fcc7ZwWId/8wGnGjNhN7a5/VTyHAsgsu3am9u+2IBnMtK2/Fr3/hnR0EJc1TlJ2GBe3Z
 Q25g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798577848; x=1799182648;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PyLCX7tMsLtlb+DDqXpsWraK++Due19wRR3nsCJyN48=;
 b=yP42ERLBDXxj+E4oMX2pV3KO1IygXLMxuKCO8mHLmoUjm5MBvy/BrIA6awWEeHNeZW
 7I2+2MVdgsv2uULV521jWx7WX3oj6DKsLLbmNo2cDfdN6TUEdYFo7KZ/X4GC07F8utD4
 TI7ovb8J4D65QFOTlyTUBsiY1J5ahXC9m8e+jE+hlm7E1Wm47Fq3pjVceWj1Jj7s0EEo
 yqi8Sg/adDmUBhre2r5igzM2ob3CDnyVAwUc2N838RPkomE0hXR3K6QUv4WLTtud48Un
 bs04BAb24Bet00X1+hkpvdXmWhDpcwiE2zBCzIB+jRqdhFdd1sX2Wk8yNHW0K6qybBT2
 4riQ==
X-Gm-Message-State: AB4q+uH4/Jkf/7FdODyiV3+oYezsVRta5twaKZbTnIZR0q5Y7D/faIMH
 SMqh3QPQlr5s+lD3S7vQMNWWv41D2+MBXPCLoTxdZLMtYECuorBYvVlkpNuJ77PnuREqRTxF2EI
 C8ib4otVWnb75yOgajPFhpiAp5dCs+xZUkw==
X-Gm-Gg: AZFdTZdpa4svz447Btk81uJgWbUsy10g8qSWSrfHvvYlgFgialfdwd/8pmTB6m1epBf
 pV0SupZ3C30uZORGjlSgBJwGY71DzkLk9I7zOKXSiuGtklKzBImJbVMXt+fuzZvb1EiYGEG5U62
 euzXOmoV/MFfnbIjmbUuGY45HVy777G1aoni++k9XfDuT4L9gJc3LSY8XLXAW6TsNF3oLnmidEm
 61taXTIkAj3Nk7qdthuPbpN5a9TPCy9AWAq7hqaulmMq1UiI6+bDx3sjICpWu/wSMum9rHwY6Z9
 P8OoGHOvsJnxhmwtVwdlwrSuGNxnVPIqhTLflQuVpABmazLFyC/UHaa4cK+EtSYQVGPpZvoxJkY
 Jytm7cwULPZqumLlHz0ugw2zDET33JxWEoc3rRgvYwjhwcMib7ZbGdraXAQ==
X-Received: by 2002:a17:907:86a0:b0:c56:cc8e:ea4a with SMTP id
 a640c23a62f3a-c59ea7be764mr1487740166b.8.1798577847572; Tue, 29 Dec 2026
 12:57:27 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 14:57:26 -0600
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 20:57:26 +0000
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <CAKcchauOj13YQLA2TGGKkcg-WY7=corb3W7Emy7JPAGZ_-xEjw@mail.gmail.com>
References: <CAKcchauOj13YQLA2TGGKkcg-WY7=corb3W7Emy7JPAGZ_-xEjw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 14:57:26 -0600
X-Gm-Features: Aa3M54qA_-sAjZm_52eOBsB8fBJxD9o_8F3qLtPc8h9TML0fc3hTtNdmg10AHHA
Message-ID: <CAKcchatX7T-Kb95cweZ+0_JcGJaEesBo=rpnH44DjxXvEXr5RA@mail.gmail.com>
To: frank@lichtenheld.com
Content-Type: multipart/mixed; boundary="000000000000b4d7430663cc09fe"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xieGE-0000000066p-1Tfg
Subject: Re: [Openvpn-devel] [PATCH] options: remove every pulled
 dhcp-option from the script env
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: openvpn-devel@lists.sourceforge.net
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b4d7430663cc09fe
Content-Type: multipart/alternative; boundary="000000000000b4d7420663cc09fc"

--000000000000b4d7420663cc09fc
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

Gerrit 2438 still has the first version, without the unit test you
asked for. Attached is v3: the same code as v2, rebased on current
master (6124831), because v2 no longer applies with plain git apply
after 5a746331. Same Change-Id. Could you upload it as patch set 2 when
you have a moment?

Retested on 6124831 with an ASan+UBSan build and --enable-werror (as
before, Claude ran the tests): no warnings, clang-format clean, make
check passes including the new test_delete_all_dhcp_fo (t_net.sh fails
with and without the patch, as the test box has no dummy interface),
and the server/client test still leaves only the new values after an
update or removal, with no leak reports.

FYI, GitHub PR #1224 from Dec 28 changes the same loop.

Robson

On Mon, Dec 21, 2026 09:05 AM, Robson Pereira <robsonapwork@gmail.com>
wrote:

> Hi Frank,
>
> You asked on 2438 for a unit test. v2 with one is attached, with the
> same Change-Id.
>
> To make delete_all_dhcp_fo() callable from a test, I moved it unchanged
> from options.c to options_util.c, next to the other PUSH_UPDATE helpers,
> and declared it in options_util.h. The new test in test_misc builds an
> env set with runs of adjacent dhcp-options, one of them at the head of
> the list, plus entries that must stay: a foreign_option that is not a
> dhcp-option, and a normal variable whose value looks like one. It checks
> what is left and foreign_option_index. It runs once with an env set that
> owns its entries, like https://www.google.com/url?q=
> http://c2.es&source=gmail&ust=1797948199950000&sa=E, and once with a
> gc_arena. For that,
> test_misc now also links env_set.c, run_command.c and
> mock_win32_execve.c, as the user_pass test does.
>
> I checked that the test catches both problems: with the old loop it
> fails because an old entry is left behind, and with the new loop but
> without the frees, LeakSanitizer reports the leak. With the fix it
> passes under ASan. make check passes except t_net.sh (no dummy interface
> here), cmake/ctest passes, and the server and client test from v1 still
> shows only the new values after an update or removal.
>
> Regards,
> Robson
>
> On Tue, Dec 15, 2026 03:53 PM, Frank Lichtenheld <frank@lichtenheld.com>
> wrote:
>
>> On Mon, Dec 14, 2026 at 10:19:30AM -0600, Robson Pereira wrote:
>> > Hi,
>> >
>> > This fixes GitHub #1174. When a PUSH_UPDATE replaces or removes
>> > --dhcp-option, delete_all_dhcp_fo() skips every second foreign_option_*
>> > in a row. The --up script that runs after the update then still gets
>> > some of the old values: an old WINS server next to the new one, or
>> > still there after "-dhcp-option". The removed items were also never
>> > freed.
>>
>> Put into Gerrit as https://gerrit.openvpn.net/c/openvpn/+/2438
>>
>> Regards,
>> --
>>   Frank Lichtenheld
>>
>

--000000000000b4d7420663cc09fc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Frank,<br><br>Gerrit 2438 still has the fi=
rst version, without the unit test you<br>asked for. Attached is v3: the sa=
me code as v2, rebased on current<br>master (6124831), because v2 no longer=
 applies with plain git apply<br>after 5a746331. Same Change-Id. Could you =
upload it as patch set 2 when<br>you have a moment?<br><br>Retested on 6124=
831 with an ASan+UBSan build and --enable-werror (as<br>before, Claude ran =
the tests): no warnings, clang-format clean, make<br>check passes including=
 the new test_delete_all_dhcp_fo (t_net.sh fails<br>with and without the pa=
tch, as the test box has no dummy interface),<br>and the server/client test=
 still leaves only the new values after an<br>update or removal, with no le=
ak reports.<br><br>FYI, GitHub PR #1224 from Dec 28 changes the same loop.<=
br><br>Robson<br></div></body></html><br><div class=3D"gmail_extra"><div>On=
 Mon, Dec 21, 2026 09:05 AM, Robson Pereira &lt;<a href=3D"mailto:robsonapw=
ork@gmail.com">robsonapwork@gmail.com</a>&gt; wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex"><div><div dir=3D"auto">Hi Frank,<br><br>You asked on 2438 for=
 a unit test. v2 with one is attached, with the<br>same Change-Id.<br><br>T=
o make delete_all_dhcp_fo() callable from a test, I moved it unchanged<br>f=
rom options.c to options_util.c, next to the other PUSH_UPDATE helpers,<br>=
and declared it in options_util.h. The new test in test_misc builds an<br>e=
nv set with runs of adjacent dhcp-options, one of them at the head of<br>th=
e list, plus entries that must stay: a foreign_option that is not a<br>dhcp=
-option, and a normal variable whose value looks like one. It checks<br>wha=
t is left and foreign_option_index. It runs once with an env set that<br>ow=
ns its entries, like <a href=3D"https://www.google.com/url?q=3Dhttp://c2.es=
&amp;source=3Dgmail&amp;ust=3D1797948199950000&amp;sa=3DE" target=3D"_blank=
">https://www.google.com/url?q=3D<wbr>http://c2.es&amp;source=3Dgmail&amp;u=
st=3D<wbr>1797948199950000&amp;sa=3DE</a>, and once with a gc_arena. For th=
at,<br>test_misc now also links env_set.c, run_command.c and<br>mock_win32_=
execve.c, as the user_pass test does.<br><br>I checked that the test catche=
s both problems: with the old loop it<br>fails because an old entry is left=
 behind, and with the new loop but<br>without the frees, LeakSanitizer repo=
rts the leak. With the fix it<br>passes under ASan. make check passes excep=
t t_net.sh (no dummy interface<br>here), cmake/ctest passes, and the server=
 and client test from v1 still<br>shows only the new values after an update=
 or removal.<br><br>Regards,<br>Robson</div></div><br><div class=3D"gmail_e=
xtra"><div>On Tue, Dec 15, 2026 03:53 PM, Frank Lichtenheld &lt;<a href=3D"=
mailto:frank@lichtenheld.com" target=3D"_blank">frank@lichtenheld.com</a>&g=
t; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">On Mon, Dec 14, 2026 at 10:19:3=
0AM -0600, Robson Pereira wrote:<br>
&gt; Hi,<br>
&gt; <br>
&gt; This fixes GitHub #1174. When a PUSH_UPDATE replaces or removes<br>
&gt; --dhcp-option, delete_all_dhcp_fo() skips every second foreign_option_=
*<br>
&gt; in a row. The --up script that runs after the update then still gets<b=
r>
&gt; some of the old values: an old WINS server next to the new one, or<br>
&gt; still there after &quot;-dhcp-option&quot;. The removed items were als=
o never<br>
&gt; freed.<br>
<br>
Put into Gerrit as <a href=3D"https://gerrit.openvpn.net/c/openvpn/+/2438" =
rel=3D"noreferrer" target=3D"_blank">https://gerrit.openvpn.net/c/o<wbr>pen=
vpn/+/2438</a><br>
<br>
Regards,<br>
-- <br>
=C2=A0 Frank Lichtenheld<br>
</blockquote></div></div></blockquote></div></div>

--000000000000b4d7420663cc09fc--
--000000000000b4d7430663cc09fe
Content-Type: text/x-patch; charset="UTF-8"; 
	name="v3-0001-options-remove-every-pulled-dhcp-option-from-the-.patch"
Content-Disposition: attachment; 
	filename="v3-0001-options-remove-every-pulled-dhcp-option-from-the-.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: da48c86855c4f453_0.1

RnJvbSAwNGZlYjA3ZDEzNzhjZjAzOWVkNDAyODgwNThlNmIzODBiYzMyZjcwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAxNCBEZWMgMjAyNiAxNTozNjowMCArMDAwMApTdWJqZWN0OiBbUEFUQ0gg
djNdIG9wdGlvbnM6IHJlbW92ZSBldmVyeSBwdWxsZWQgZGhjcC1vcHRpb24gZnJvbSB0aGUgc2Ny
aXB0CiBlbnYKCmRlbGV0ZV9hbGxfZGhjcF9mbygpIG1vdmVkICJwcmV2IiB0byB0aGUgY3VycmVu
dCBpdGVtIGV2ZW4gYWZ0ZXIgaXQKaGFkIHVubGlua2VkIHRoYXQgaXRlbS4gV2hlbiB0d28gZm9y
ZWlnbl9vcHRpb25fKiBlbnRyaWVzIHdpdGggYQpkaGNwLW9wdGlvbiBzYXQgbmV4dCB0byBlYWNo
IG90aGVyIGluIHRoZSBlbnYgbGlzdCwgdGhlIHNlY29uZCBvbmUgd2FzCiJ1bmxpbmtlZCIgZnJv
bSB0aGUgYWxyZWFkeSByZW1vdmVkIGZpcnN0IG9uZSwgc28gaXQgc3RheWVkIGluIHRoZQpsaXN0
IHdoaWxlIGZvcmVpZ25fb3B0aW9uX2luZGV4IHdhcyBzdGlsbCBkZWNyZW1lbnRlZCBmb3IgaXQu
CgpUaGlzIHJ1bnMgd2hlbiBhIFBVU0hfVVBEQVRFIHJlcGxhY2VzIG9yIHJlbW92ZXMgLS1kaGNw
LW9wdGlvbi4gVGhlCi0tdXAgc2NyaXB0IHRoYXQgcnVucyBhZnRlciB0aGUgdXBkYXRlIHRoZW4g
c3RpbGwgc2VlcyBzb21lIG9mIHRoZSBvbGQKdmFsdWVzLCBhbmQgbmV3IGVudHJpZXMgcmV1c2Ug
dGhlIGxvdyBudW1iZXJzLCBzbyBvbGQgYW5kIG5ldyB2YWx1ZXMKZ2V0IG1peGVkLiBXaXRoCgog
IHB1c2ggImRoY3Atb3B0aW9uIFdJTlMgMTAuMTc0LjAuNTMiCiAgcHVzaCAiZGhjcC1vcHRpb24g
V0lOUyAxMC4xNzQuMC41NCIKICBwdXNoICJkaGNwLW9wdGlvbiBOVFAgMTAuMTc0LjAuNTUiCgph
IGxhdGVyIFBVU0hfVVBEQVRFIG9mICJkaGNwLW9wdGlvbiBXSU5TIDEwLjE3NC4wLjk5IiBtYWRl
IHRoZSBjbGllbnQKcGFzcyAiZm9yZWlnbl9vcHRpb25fMT1kaGNwLW9wdGlvbiBXSU5TIDEwLjE3
NC4wLjk5IiBhbmQKImZvcmVpZ25fb3B0aW9uXzI9ZGhjcC1vcHRpb24gV0lOUyAxMC4xNzQuMC41
NCIgdG8gLS11cC4gQWZ0ZXIgYQoiLWRoY3Atb3B0aW9uIiB1cGRhdGUsIGZvcmVpZ25fb3B0aW9u
XzIgd2l0aCB0aGUgb2xkIFdJTlMgc2VydmVyIHdhcwpzdGlsbCBwYXNzZWQuCgpXYWxrIHRoZSBs
aXN0IHdpdGggYSBwb2ludGVyIHRvIHRoZSBsaW5rIGluc3RlYWQsIGFuZCBvbmx5IGFkdmFuY2Ug
aXQKcGFzdCBpdGVtcyB0aGF0IGFyZSBrZXB0LiBBbHNvIGZyZWUgdGhlIHJlbW92ZWQgaXRlbXMg
d2hlbiB0aGUgZW52IHNldApvd25zIHRoZW0gKGdjID09IE5VTEwsIGFzIGZvciBjLT5jMi5lcyks
IGxpa2UgZW52X3NldF9kZWwoKSBkb2VzOyB0aGV5CnVzZWQgdG8gYmUgbGVha2VkIG9uIGV2ZXJ5
IHVwZGF0ZS4KCk1vdmUgdGhlIGZ1bmN0aW9uIHRvIG9wdGlvbnNfdXRpbC5jIHNvIHRoYXQgYSB1
bml0IHRlc3QgaW4gdGVzdF9taXNjCmNhbiBjYWxsIGl0LiBUaGUgdGVzdCByZW1vdmVzIHJ1bnMg
b2YgYWRqYWNlbnQgZGhjcC1vcHRpb25zLCBpbmNsdWRpbmcKb25lIGF0IHRoZSBoZWFkIG9mIHRo
ZSBsaXN0LCBrZWVwcyBldmVyeXRoaW5nIGVsc2UsIGFuZCBydW5zIHdpdGggYW4KZW52IHNldCB0
aGF0IG93bnMgaXRzIGVudHJpZXMgYW5kIHdpdGggb25lIHRoYXQgdXNlcyBhIGdjX2FyZW5hLiBX
aXRoCnRoZSBvbGQgbG9vcCBpdCBmYWlsczsgd2l0aG91dCB0aGUgZnJlZXMsIExlYWtTYW5pdGl6
ZXIgcmVwb3J0cyB0aGUKbGVhay4KCkFsc28gdGVzdGVkIHdpdGggYSBzZXJ2ZXIgYW5kIGNsaWVu
dCBvbiAxMjcuMC4wLjEgYW5kIGFuIC0tdXAgc2NyaXB0CnRoYXQgbG9ncyBmb3JlaWduX29wdGlv
bl8qOiBhZnRlciB0aGUgdXBkYXRlIG9ubHkgdGhlIG5ldyB2YWx1ZXMgYXJlCmxlZnQsIGZvciB1
cGRhdGUgYW5kIGZvciByZW1vdmFsLCBhbmQgYW4gQVNhbiBidWlsZCByZXBvcnRzIG5vIGxlYWtz
LgoKR2l0SHViOiBjbG9zZXMgT3BlblZQTi9vcGVudnBuIzExNzQKQXNzaXN0ZWQtYnk6IENsYXVk
ZSBDb2RlOmNsYXVkZS1vcHVzLTUtNQpDaGFuZ2UtSWQ6IEkxNjZmN2E5N2YyMWI3ZTYyNjU5NTdj
ZTAzYmZjNzhiNmZhNGU1MWUzClNpZ25lZC1vZmYtYnk6IFJvYnNvbiBQZXJlaXJhIDxyb2Jzb25h
cHdvcmtAZ21haWwuY29tPgotLS0KIENNYWtlTGlzdHMudHh0ICAgICAgICAgICAgICAgICAgICAg
ICB8ICAzICsKIHNyYy9vcGVudnBuL29wdGlvbnMuYyAgICAgICAgICAgICAgICB8IDM1ICstLS0t
LS0tLS0tCiBzcmMvb3BlbnZwbi9vcHRpb25zX3V0aWwuYyAgICAgICAgICAgfCAzOSArKysrKysr
KysrKysKIHNyYy9vcGVudnBuL29wdGlvbnNfdXRpbC5oICAgICAgICAgICB8IDE2ICsrKysrCiB0
ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vTWFrZWZpbGUuYW0gfCAgMyArCiB0ZXN0cy91bml0X3Rl
c3RzL29wZW52cG4vdGVzdF9taXNjLmMgfCA5MSArKysrKysrKysrKysrKysrKysrKysrKysrKyst
CiA2IGZpbGVzIGNoYW5nZWQsIDE1MiBpbnNlcnRpb25zKCspLCAzNSBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9DTWFrZUxpc3RzLnR4dCBiL0NNYWtlTGlzdHMudHh0CmluZGV4IDk3YWE4MWIy
Li4wN2QwZjBiMSAxMDA2NDQKLS0tIGEvQ01ha2VMaXN0cy50eHQKKysrIGIvQ01ha2VMaXN0cy50
eHQKQEAgLTg3NSwxMSArODc1LDE0IEBAIGlmIChCVUlMRF9URVNUSU5HKQogCiAgICAgdGFyZ2V0
X3NvdXJjZXModGVzdF9taXNjIFBSSVZBVEUKICAgICAgICAgdGVzdHMvdW5pdF90ZXN0cy9vcGVu
dnBuL21vY2tfZ2V0X3JhbmRvbS5jCisgICAgICAgIHRlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi9t
b2NrX3dpbjMyX2V4ZWN2ZS5jCiAgICAgICAgIHRlc3RzL3VuaXRfdGVzdHMvb3BlbnZwbi90ZXN0
X3NjaGVkdWxlLmMKKyAgICAgICAgc3JjL29wZW52cG4vZW52X3NldC5jCiAgICAgICAgIHNyYy9v
cGVudnBuL29wdGlvbnNfdXRpbC5jCiAgICAgICAgIHNyYy9vcGVudnBuL290aW1lLmMKICAgICAg
ICAgc3JjL29wZW52cG4vc3NsX3V0aWwuYwogICAgICAgICBzcmMvb3BlbnZwbi9saXN0LmMKKyAg
ICAgICAgc3JjL29wZW52cG4vcnVuX2NvbW1hbmQuYwogICAgICAgICBzcmMvb3BlbnZwbi9zZXNz
aW9uX2lkLmMKICAgICAgICAgc3JjL29wZW52cG4vc2NoZWR1bGUuYwogICAgICAgICBzcmMvb3Bl
bnZwbi9zaXBoYXNoLmgKZGlmZiAtLWdpdCBhL3NyYy9vcGVudnBuL29wdGlvbnMuYyBiL3NyYy9v
cGVudnBuL29wdGlvbnMuYwppbmRleCA2OGQ4MDYyOC4uMmRmMDA4MWMgMTAwNjQ0Ci0tLSBhL3Ny
Yy9vcGVudnBuL29wdGlvbnMuYworKysgYi9zcmMvb3BlbnZwbi9vcHRpb25zLmMKQEAgLTEwMTIs
MzkgKzEwMTIsNiBAQCBzZXRlbnZfZm9yZWlnbl9vcHRpb24oc3RydWN0IG9wdGlvbnMgKm8sIGNv
bnN0IGNoYXIgKm9wdGlvbiwgY29uc3QgY2hhciAqdmFsdWUsCiAgICAgZ2NfZnJlZSgmZ2MpOwog
fQogCi0jaWYgIWRlZmluZWQoVEFSR0VUX0FORFJPSUQpCi1zdGF0aWMgdm9pZAotZGVsZXRlX2Fs
bF9kaGNwX2ZvKHN0cnVjdCBvcHRpb25zICpvLCBzdHJ1Y3QgZW52X2l0ZW0gKipsaXN0KQotewot
ICAgIHN0cnVjdCBlbnZfaXRlbSAqY3VycmVudCwgKnByZXY7Ci0KLSAgICBBU1NFUlQobGlzdCk7
Ci0KLSAgICBmb3IgKGN1cnJlbnQgPSAqbGlzdCwgcHJldiA9IE5VTEw7IGN1cnJlbnQgIT0gTlVM
TDsgY3VycmVudCA9IGN1cnJlbnQtPm5leHQpCi0gICAgewotICAgICAgICBpZiAoIXN0cm5jbXAo
Y3VycmVudC0+c3RyaW5nLCAiZm9yZWlnbl9vcHRpb25fIiwgc2l6ZW9mKCJmb3JlaWduX29wdGlv
bl8iKSAtIDEpKQotICAgICAgICB7Ci0gICAgICAgICAgICBjb25zdCBjaGFyICp0bXBfdmFsdWUg
PSBzdHJjaHIoY3VycmVudC0+c3RyaW5nLCAnPScpOwotICAgICAgICAgICAgaWYgKHRtcF92YWx1
ZSAmJiArK3RtcF92YWx1ZSkKLSAgICAgICAgICAgIHsKLSAgICAgICAgICAgICAgICBpZiAoIXN0
cm5jbXAodG1wX3ZhbHVlLCAiZGhjcC1vcHRpb24gIiwgc2l6ZW9mKCJkaGNwLW9wdGlvbiAiKSAt
IDEpKQotICAgICAgICAgICAgICAgIHsKLSAgICAgICAgICAgICAgICAgICAgaWYgKHByZXYpCi0g
ICAgICAgICAgICAgICAgICAgIHsKLSAgICAgICAgICAgICAgICAgICAgICAgIHByZXYtPm5leHQg
PSBjdXJyZW50LT5uZXh0OwotICAgICAgICAgICAgICAgICAgICB9Ci0gICAgICAgICAgICAgICAg
ICAgIGVsc2UKLSAgICAgICAgICAgICAgICAgICAgewotICAgICAgICAgICAgICAgICAgICAgICAg
Kmxpc3QgPSBjdXJyZW50LT5uZXh0OwotICAgICAgICAgICAgICAgICAgICB9Ci0gICAgICAgICAg
ICAgICAgICAgIG8tPmZvcmVpZ25fb3B0aW9uX2luZGV4LS07Ci0gICAgICAgICAgICAgICAgfQot
ICAgICAgICAgICAgfQotICAgICAgICB9Ci0gICAgICAgIHByZXYgPSBjdXJyZW50OwotICAgIH0K
LX0KLSNlbmRpZiAvKiBpZiAhZGVmaW5lZChUQVJHRVRfQU5EUk9JRCkgKi8KIAogI2VuZGlmIC8q
IGlmbmRlZiBfV0lOMzIgKi8KIApAQCAtMzY1Miw3ICszNjE5LDcgQEAgcmVzZXRfZGhjcF9vcHRp
b25zKHN0cnVjdCBvcHRpb25zICpvcHRpb25zLCBzdHJ1Y3QgZW52X3NldCAqZXMpCiAgICAgby0+
aHR0cF9wcm94eSA9IE5VTEw7CiAjZW5kaWYKICNlbHNlICAvKiBpZiBkZWZpbmVkKF9XSU4zMikg
fHwgZGVmaW5lZChUQVJHRVRfQU5EUk9JRCkgKi8KLSAgICBkZWxldGVfYWxsX2RoY3BfZm8ob3B0
aW9ucywgJmVzLT5saXN0KTsKKyAgICBkZWxldGVfYWxsX2RoY3BfZm8ob3B0aW9ucywgZXMpOwog
I2VuZGlmIC8qIGlmIGRlZmluZWQoX1dJTjMyKSB8fCBkZWZpbmVkKFRBUkdFVF9BTkRST0lEKSAq
LwogfQogCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9vcHRpb25zX3V0aWwuYyBiL3NyYy9vcGVu
dnBuL29wdGlvbnNfdXRpbC5jCmluZGV4IGZiZjJiZWQxLi4wNGE4NjI3MiAxMDA2NDQKLS0tIGEv
c3JjL29wZW52cG4vb3B0aW9uc191dGlsLmMKKysrIGIvc3JjL29wZW52cG4vb3B0aW9uc191dGls
LmMKQEAgLTMwNCwzICszMDQsNDIgQEAgYXBwbHlfcHVsbF9maWx0ZXIoY29uc3Qgc3RydWN0IG9w
dGlvbnMgKm8sIGNoYXIgKmxpbmUpCiAgICAgfQogICAgIHJldHVybiB0cnVlOwogfQorCisjaWYg
IWRlZmluZWQoX1dJTjMyKSAmJiAhZGVmaW5lZChUQVJHRVRfQU5EUk9JRCkKK3ZvaWQKK2RlbGV0
ZV9hbGxfZGhjcF9mbyhzdHJ1Y3Qgb3B0aW9ucyAqbywgc3RydWN0IGVudl9zZXQgKmVzKQorewor
ICAgIEFTU0VSVChlcyk7CisKKyAgICBzdHJ1Y3QgZW52X2l0ZW0gKipsaW5rID0gJmVzLT5saXN0
OworCisgICAgd2hpbGUgKCpsaW5rKQorICAgIHsKKyAgICAgICAgc3RydWN0IGVudl9pdGVtICpj
dXJyZW50ID0gKmxpbms7CisgICAgICAgIGNvbnN0IGNoYXIgKnZhbHVlID0gTlVMTDsKKworICAg
ICAgICBpZiAoIXN0cm5jbXAoY3VycmVudC0+c3RyaW5nLCAiZm9yZWlnbl9vcHRpb25fIiwgc2l6
ZW9mKCJmb3JlaWduX29wdGlvbl8iKSAtIDEpKQorICAgICAgICB7CisgICAgICAgICAgICB2YWx1
ZSA9IHN0cmNocihjdXJyZW50LT5zdHJpbmcsICc9Jyk7CisgICAgICAgIH0KKworICAgICAgICBp
ZiAodmFsdWUgJiYgIXN0cm5jbXAodmFsdWUgKyAxLCAiZGhjcC1vcHRpb24gIiwgc2l6ZW9mKCJk
aGNwLW9wdGlvbiAiKSAtIDEpKQorICAgICAgICB7CisgICAgICAgICAgICAvKiBVbmxpbmsgdGhl
IGl0ZW0gYW5kIGtlZXAgbGluayBwb2ludGluZyBhdCB0aGUgbGl2ZQorICAgICAgICAgICAgICog
cHJlZGVjZXNzb3IsIHNvIHRoZSBuZXh0IGl0ZW0gaXMgY2hlY2tlZCBhcyB3ZWxsLiAqLworICAg
ICAgICAgICAgKmxpbmsgPSBjdXJyZW50LT5uZXh0OworICAgICAgICAgICAgby0+Zm9yZWlnbl9v
cHRpb25faW5kZXgtLTsKKyAgICAgICAgICAgIGlmICghZXMtPmdjKQorICAgICAgICAgICAgewor
ICAgICAgICAgICAgICAgIHNlY3VyZV9tZW16ZXJvKGN1cnJlbnQtPnN0cmluZywgc3RybGVuKGN1
cnJlbnQtPnN0cmluZykpOworICAgICAgICAgICAgICAgIGZyZWUoY3VycmVudC0+c3RyaW5nKTsK
KyAgICAgICAgICAgICAgICBmcmVlKGN1cnJlbnQpOworICAgICAgICAgICAgfQorICAgICAgICB9
CisgICAgICAgIGVsc2UKKyAgICAgICAgeworICAgICAgICAgICAgbGluayA9ICZjdXJyZW50LT5u
ZXh0OworICAgICAgICB9CisgICAgfQorfQorI2VuZGlmIC8qIGlmICFkZWZpbmVkKF9XSU4zMikg
JiYgIWRlZmluZWQoVEFSR0VUX0FORFJPSUQpICovCmRpZmYgLS1naXQgYS9zcmMvb3BlbnZwbi9v
cHRpb25zX3V0aWwuaCBiL3NyYy9vcGVudnBuL29wdGlvbnNfdXRpbC5oCmluZGV4IGU5YzAzN2Q1
Li41ZDFmMzg0NSAxMDA2NDQKLS0tIGEvc3JjL29wZW52cG4vb3B0aW9uc191dGlsLmgKKysrIGIv
c3JjL29wZW52cG4vb3B0aW9uc191dGlsLmgKQEAgLTExNCw0ICsxMTQsMjAgQEAgYm9vbCBhcHBs
eV9wdWxsX2ZpbHRlcihjb25zdCBzdHJ1Y3Qgb3B0aW9ucyAqbywgY2hhciAqbGluZSk7CiAgKi8K
IGJvb2wgY2hlY2tfcHVzaF91cGRhdGVfb3B0aW9uX2ZsYWdzKGNoYXIgKmxpbmUsIHNpemVfdCAq
aSwgdWludDY0X3QgKmZsYWdzKTsKIAorI2lmICFkZWZpbmVkKF9XSU4zMikgJiYgIWRlZmluZWQo
VEFSR0VUX0FORFJPSUQpCisvKioKKyAqIFJlbW92ZSBldmVyeSBwdWxsZWQgLS1kaGNwLW9wdGlv
biBmcm9tIHRoZSBzY3JpcHQgZW52aXJvbm1lbnQsIHdoZW4gYQorICogUFVTSF9VUERBVEUgcmVw
bGFjZXMgb3IgcmVtb3ZlcyAtLWRoY3Atb3B0aW9uLgorICoKKyAqIERlbGV0ZXMgYWxsIFxjIGZv
cmVpZ25fb3B0aW9uX04gZW50cmllcyBvZiBccCBlcyB3aG9zZSB2YWx1ZSBzdGFydHMKKyAqIHdp
dGggImRoY3Atb3B0aW9uICIgYW5kIGRlY3JlbWVudHMgXGMgby0+Zm9yZWlnbl9vcHRpb25faW5k
ZXggb25jZSBmb3IKKyAqIGVhY2ggb2YgdGhlbS4gIFJlbW92ZWQgZW50cmllcyBhcmUgZnJlZWQg
aWYgXHAgZXMgb3ducyB0aGVtCisgKiAoXGMgZXMtPmdjIGlzIE5VTEwpLgorICoKKyAqIEBwYXJh
bSBvICAgdGhlIG9wdGlvbnMgd2hvc2UgZm9yZWlnbl9vcHRpb25faW5kZXggaXMgYWRqdXN0ZWQK
KyAqIEBwYXJhbSBlcyAgdGhlIGVudmlyb25tZW50IHNldCB0byBjbGVhbiB1cAorICovCit2b2lk
IGRlbGV0ZV9hbGxfZGhjcF9mbyhzdHJ1Y3Qgb3B0aW9ucyAqbywgc3RydWN0IGVudl9zZXQgKmVz
KTsKKyNlbmRpZgorCiAjZW5kaWYgLyogaWZuZGVmIE9QVElPTlNfVVRJTF9IXyAqLwpkaWZmIC0t
Z2l0IGEvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFtIGIvdGVzdHMvdW5pdF90
ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFtCmluZGV4IGRlNDk4ZDI2Li45YWViZWIzMiAxMDA2NDQK
LS0tIGEvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFtCisrKyBiL3Rlc3RzL3Vu
aXRfdGVzdHMvb3BlbnZwbi9NYWtlZmlsZS5hbQpAQCAtNDA4LDE0ICs0MDgsMTcgQEAgbWlzY190
ZXN0ZHJpdmVyX1NPVVJDRVMgPSB0ZXN0X21pc2MuYyBcCiAJdGVzdF9zY2hlZHVsZS5jIHRlc3Rf
c2NoZWR1bGUuaCBcCiAJbW9ja19tc2cuYyB0ZXN0X2NvbW1vbi5oICBcCiAJbW9ja19nZXRfcmFu
ZG9tLmMgXAorCW1vY2tfd2luMzJfZXhlY3ZlLmMgXAogCSQodG9wX3NyY2Rpcikvc3JjL2NvbXBh
dC9jb21wYXQtc3RybGNweS5jIFwKIAkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL2J1ZmZlci5j
IFwKKwkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL2Vudl9zZXQuYyBcCiAJJCh0b3Bfc3JjZGly
KS9zcmMvb3BlbnZwbi9vcHRpb25zX3V0aWwuYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZw
bi9zc2xfdXRpbC5jIFwKIAkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL3dpbjMyLXV0aWwuYyBc
CiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9wbGF0Zm9ybS5jIFwKIAkkKHRvcF9zcmNkaXIp
L3NyYy9vcGVudnBuL2xpc3QuYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9vdGltZS5j
IFwKKwkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL3J1bl9jb21tYW5kLmMgXAogCSQodG9wX3Ny
Y2Rpcikvc3JjL29wZW52cG4vc2NoZWR1bGUuYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZw
bi9zaXBoYXNoLmMgXAogCSQodG9wX3NyY2Rpcikvc3JjL29wZW52cG4vc2lwaGFzaF9yZWZlcmVu
Y2UuYyBcCmRpZmYgLS1naXQgYS90ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMg
Yi90ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMKaW5kZXggYWVhNDBmMGUuLjA2
NDJkMTFiIDEwMDY0NAotLS0gYS90ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMK
KysrIGIvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL3Rlc3RfbWlzYy5jCkBAIC00NSw2ICs0NSw3
IEBACiAjaW5jbHVkZSAid2luMzItdXRpbC5oIgogI2VuZGlmCiAjaW5jbHVkZSAidGVzdF9zY2hl
ZHVsZS5oIgorI2luY2x1ZGUgImVudl9zZXQuaCIKIAogc3RhdGljIHZvaWQKIHRlc3RfY29tcGF0
X2x6b19zdHJpbmcodm9pZCAqKnN0YXRlKQpAQCAtNTUwLDYgKzU1MSw5MSBAQCB0ZXN0X3NpZF9o
YXNoX2xpc3Qodm9pZCAqKnN0YXRlKQogICAgIGdjX2ZyZWUoJmdjKTsKIH0KIAorI2lmICFkZWZp
bmVkKF9XSU4zMikgJiYgIWRlZmluZWQoVEFSR0VUX0FORFJPSUQpCisvKiBDb3VudCB0aGUgZW50
cmllcyBvZiBlcywgYW5kIHRob3NlIHRoYXQgYXJlIHB1bGxlZCBkaGNwLW9wdGlvbnMgKi8KK3N0
YXRpYyB2b2lkCitjb3VudF9lbnYoY29uc3Qgc3RydWN0IGVudl9zZXQgKmVzLCBpbnQgKnRvdGFs
LCBpbnQgKmRoY3ApCit7CisgICAgKnRvdGFsID0gMDsKKyAgICAqZGhjcCA9IDA7CisgICAgZm9y
IChjb25zdCBzdHJ1Y3QgZW52X2l0ZW0gKmUgPSBlcy0+bGlzdDsgZTsgZSA9IGUtPm5leHQpCisg
ICAgeworICAgICAgICAoKnRvdGFsKSsrOworICAgICAgICBpZiAoc3Ryc3RyKGUtPnN0cmluZywg
Ij1kaGNwLW9wdGlvbiAiKSkKKyAgICAgICAgeworICAgICAgICAgICAgKCpkaGNwKSsrOworICAg
ICAgICB9CisgICAgfQorfQorCitzdGF0aWMgdm9pZAorY2hlY2tfZGVsZXRlX2FsbF9kaGNwX2Zv
KHN0cnVjdCBlbnZfc2V0ICplcykKK3sKKyAgICBzdHJ1Y3Qgb3B0aW9ucyBvOworICAgIENMRUFS
KG8pOworCisgICAgLyogZW52X3NldF9hZGQoKSBwcmVwZW5kcywgc28gdGhlIGxpc3QgaG9sZHMg
dGhlc2UgaW4gcmV2ZXJzZSBvcmRlcjoKKyAgICAgKiBydW5zIG9mIGFkamFjZW50IGRoY3Atb3B0
aW9ucywgb25lIGF0IHRoZSBoZWFkIGFuZCBvbmUgYXQgdGhlIGVuZCAqLworICAgIHNldGVudl9z
dHIoZXMsICJmb3JlaWduX29wdGlvbl8xIiwgImRoY3Atb3B0aW9uIFdJTlMgMTAuMTc0LjAuNTMi
KTsKKyAgICBzZXRlbnZfc3RyKGVzLCAiZGV2IiwgInR1bjAiKTsKKyAgICBzZXRlbnZfc3RyKGVz
LCAiZm9yZWlnbl9vcHRpb25fMiIsICJkaGNwLW9wdGlvbiBXSU5TIDEwLjE3NC4wLjU0Iik7Cisg
ICAgc2V0ZW52X3N0cihlcywgImZvcmVpZ25fb3B0aW9uXzMiLCAiZGhjcC1vcHRpb24gTlRQIDEw
LjE3NC4wLjU1Iik7CisgICAgc2V0ZW52X3N0cihlcywgImZvcmVpZ25fb3B0aW9uXzQiLCAiZGhj
cC1vcHRpb24gTkJERCAxMC4xNzQuMC41NiIpOworICAgIC8qIG5vdCBhIHB1bGxlZCBkaGNwLW9w
dGlvbiwgbXVzdCBiZSBrZXB0ICovCisgICAgc2V0ZW52X3N0cihlcywgImZvcmVpZ25fb3B0aW9u
XzUiLCAiZGhjcC1vcHRpb25YIDEwLjE3NC4wLjU3Iik7CisgICAgc2V0ZW52X3N0cihlcywgImNv
bW1lbnQiLCAiZGhjcC1vcHRpb24gV0lOUyAxMC4xNzQuMC41OCIpOworICAgIHNldGVudl9zdHIo
ZXMsICJmb3JlaWduX29wdGlvbl82IiwgImRoY3Atb3B0aW9uIERPTUFJTiBleGFtcGxlLm9yZyIp
OworICAgIG8uZm9yZWlnbl9vcHRpb25faW5kZXggPSA2OworCisgICAgaW50IHRvdGFsLCBkaGNw
OworICAgIGNvdW50X2VudihlcywgJnRvdGFsLCAmZGhjcCk7CisgICAgYXNzZXJ0X2ludF9lcXVh
bCh0b3RhbCwgOCk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChkaGNwLCA2KTsKKworICAgIGRlbGV0
ZV9hbGxfZGhjcF9mbygmbywgZXMpOworCisgICAgY291bnRfZW52KGVzLCAmdG90YWwsICZkaGNw
KTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKHRvdGFsLCAzKTsKKyAgICBhc3NlcnRfaW50X2VxdWFs
KGRoY3AsIDEpOyAvKiB0aGUgImNvbW1lbnQiIGVudHJ5ICovCisgICAgYXNzZXJ0X2ludF9lcXVh
bChvLmZvcmVpZ25fb3B0aW9uX2luZGV4LCAxKTsKKyAgICBhc3NlcnRfc3RyaW5nX2VxdWFsKGVu
dl9zZXRfZ2V0KGVzLCAiZGV2IiksICJkZXY9dHVuMCIpOworICAgIGFzc2VydF9zdHJpbmdfZXF1
YWwoZW52X3NldF9nZXQoZXMsICJmb3JlaWduX29wdGlvbl81IiksCisgICAgICAgICAgICAgICAg
ICAgICAgICAiZm9yZWlnbl9vcHRpb25fNT1kaGNwLW9wdGlvblggMTAuMTc0LjAuNTciKTsKKyAg
ICBhc3NlcnRfc3RyaW5nX2VxdWFsKGVudl9zZXRfZ2V0KGVzLCAiY29tbWVudCIpLCAiY29tbWVu
dD1kaGNwLW9wdGlvbiBXSU5TIDEwLjE3NC4wLjU4Iik7CisgICAgZm9yIChpbnQgaSA9IDE7IGkg
PD0gNjsgaSsrKQorICAgIHsKKyAgICAgICAgY2hhciBuYW1lWzMyXTsKKyAgICAgICAgc25wcmlu
dGYobmFtZSwgc2l6ZW9mKG5hbWUpLCAiZm9yZWlnbl9vcHRpb25fJWQiLCBpKTsKKyAgICAgICAg
aWYgKGkgIT0gNSkKKyAgICAgICAgeworICAgICAgICAgICAgYXNzZXJ0X251bGwoZW52X3NldF9n
ZXQoZXMsIG5hbWUpKTsKKyAgICAgICAgfQorICAgIH0KKworICAgIC8qIG5vdGhpbmcgbGVmdCB0
byByZW1vdmUgKi8KKyAgICBkZWxldGVfYWxsX2RoY3BfZm8oJm8sIGVzKTsKKyAgICBjb3VudF9l
bnYoZXMsICZ0b3RhbCwgJmRoY3ApOworICAgIGFzc2VydF9pbnRfZXF1YWwodG90YWwsIDMpOwor
ICAgIGFzc2VydF9pbnRfZXF1YWwoby5mb3JlaWduX29wdGlvbl9pbmRleCwgMSk7Cit9CisKK3N0
YXRpYyB2b2lkCit0ZXN0X2RlbGV0ZV9hbGxfZGhjcF9mbyh2b2lkICoqc3RhdGUpCit7CisgICAg
LyogdGhlIGVudiBzZXQgb3ducyBpdHMgZW50cmllcywgYXMgYy0+YzIuZXMgZG9lczsgdGhlIHJl
bW92ZWQgb25lcworICAgICAqIG11c3QgYmUgZnJlZWQsIHdoaWNoIEFTYW4gYnVpbGRzIGNoZWNr
IGZvciAqLworICAgIHN0cnVjdCBlbnZfc2V0ICplcyA9IGVudl9zZXRfY3JlYXRlKE5VTEwpOwor
ICAgIGNoZWNrX2RlbGV0ZV9hbGxfZGhjcF9mbyhlcyk7CisgICAgZW52X3NldF9kZXN0cm95KGVz
KTsKKworICAgIC8qIHRoZSBlbnRyaWVzIGJlbG9uZyB0byBhIGdjX2FyZW5hICovCisgICAgc3Ry
dWN0IGdjX2FyZW5hIGdjID0gZ2NfbmV3KCk7CisgICAgZXMgPSBlbnZfc2V0X2NyZWF0ZSgmZ2Mp
OworICAgIGNoZWNrX2RlbGV0ZV9hbGxfZGhjcF9mbyhlcyk7CisgICAgZ2NfZnJlZSgmZ2MpOwor
fQorI2VuZGlmIC8qIGlmICFkZWZpbmVkKF9XSU4zMikgJiYgIWRlZmluZWQoVEFSR0VUX0FORFJP
SUQpICovCisKIGNvbnN0IHN0cnVjdCBDTVVuaXRUZXN0IG1pc2NfdGVzdHNbXSA9IHsKICNpZmRl
ZiBfV0lOMzIKICAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3Rfd2luX3BhdGhfaW5fZGlyKSwKQEAg
LTU2MSw3ICs2NDcsMTAgQEAgY29uc3Qgc3RydWN0IENNVW5pdFRlc3QgbWlzY190ZXN0c1tdID0g
ewogICAgIGNtb2NrYV91bml0X3Rlc3QodGVzdF9saXN0KSwKICAgICBjbW9ja2FfdW5pdF90ZXN0
KHRlc3RfYXRvaV92YXJpYW50cyksCiAgICAgY21vY2thX3VuaXRfdGVzdChzY2hlZHVsZV90ZXN0
KSwKLSAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3Rfc2lkX2hhc2hfbGlzdCkKKyAgICBjbW9ja2Ff
dW5pdF90ZXN0KHRlc3Rfc2lkX2hhc2hfbGlzdCksCisjaWYgIWRlZmluZWQoX1dJTjMyKSAmJiAh
ZGVmaW5lZChUQVJHRVRfQU5EUk9JRCkKKyAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3RfZGVsZXRl
X2FsbF9kaGNwX2ZvKSwKKyNlbmRpZgogfTsKIAogaW50Ci0tIAoyLjQzLjAKCg==
--000000000000b4d7430663cc09fe
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--000000000000b4d7430663cc09fe
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--000000000000b4d7430663cc09fe--

