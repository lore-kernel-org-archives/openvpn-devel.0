Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2C1606A333
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HeY7q+t0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=FYsZ9pOT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ATJsJiH2;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5GSeZxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Content-Type:To:Message-ID:Date
	:MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wP5A2+8XRqXSxR7i4GSQLAy1NJd/JmmNsfYiwIJ7f+U=; b=HeY7q+t0zz2Vo6NjZAO2O0fLaY
	pQgZ2Q69HvyXTqabLcFE2y34czCdhuueLbUwXe5nBuOknetjgcEaGmjjsmoJVUAGNrTav3x9e3z6Z
	1Qp+Yq3ZP76v+yTEsxDB+iZ9YR9tP2l7a4zomTgBjrIVPcnlL9lPtlOvRyXT53Czi3A4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfe15-00000000639-3hOb;
	Mon, 21 Dec 2026 14:05:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xfe13-0000000062v-3Mxj
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:05:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=XKr/1/f6eiD6LgTPw4YwRZqVmF6VJ/aXZ8KM8aElz4w=; b=F
 YsZ9pOTQ+vT3Pj0mF7dOt8EFNmCt6B+RyiUyp1tcSzJ4qLYMRouLQs27YHpAvGOqbVcRCYeAhHjzn
 5k6TBbiuzjFNQ9dT/kjlddBUkuMHAmpIndaXTKMQagP3Geu9xJRfMC7m2s+M76sp1ABxHxDJPyCZJ
 bqm8ZF2FCSGOySUI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=XKr/1/f6eiD6LgTPw4YwRZqVmF6VJ/aXZ8KM8aElz4w=; b=ATJsJiH2dVXLTNpR0oOw+KC+mO
 bieeOYRtbCBGse40mbIP5QRtGCDt2F4mATDOk2pHRshzA12wh8I/Zno9IaWo2K1kH9eOOhwxKUhsM
 bR/Cwf5muuJZ/CZR3wb9n8pXeKnNIHMnQzU8I1O4GS6+YYXhGSrfKvBEq5IxJ3j7W0pQ=;
Received: from mail-ej1-f50.google.com ([209.85.218.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfe12-000000003pd-0CIo for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 14:05:29 +0000
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so569316966b.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 06:05:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797861921; cv=none;
 d=google.com; s=arc-20260327;
 b=MNMn8xpwlmuSKrKMMrSKjt3uTVBMz3XW7hPHy1jquQ0MeSlmrxtcrU32fE8hQ3LoBk
 64RO53Wj59g1mHOvAcJXAJ7pRqbi4z7kNeBgDfz91UtYFH68Nqtbm/3ivTraIia2lSga
 p6CmxaHlnw7HUXVJdlUzldWL+SY2A+OeZm4ZjFziF1uC+cuKwZ7hh8ZcPGJQAbvqyI7g
 nVmiFlM52+2GZul/DoFsCmYUrzW8RAbks5sGzANRywFGv7V2Tw9NMecGF063RuAZvu6a
 sjmJzIFs7H0PCewYHha4RGht7HQcxjdI/50uwSxBgQ5frTFOADGpiO5coIbUBQlyC2vv
 YsUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=XKr/1/f6eiD6LgTPw4YwRZqVmF6VJ/aXZ8KM8aElz4w=;
 fh=D3P/fcWLoOzIdcuAVEkvDmBWvYXtPIckBT7hBp7YjQg=;
 b=U/DhSLhOr7gXuBgqXuWR9x+x3zqc4ltq9xRUW78i8igUHvSi7vTzdfaBhwoeWBDvAv
 evuZpXBHkIaq3Ze7chu6Hf7VySmfO9Gok8bRq4IoQCmgkcqs4EpMr/ryD8VRFKAwlJ3U
 2cx+dON9fqo/tF9BqKcy06wyUMc2QoQryooOI0FSdJNTpAAvNnPq4ciPrAB3IZ9Z54KR
 KhwxQEQh+wpZ71ngKNXbvwuMZuVNN9wYYKmhKYDM8SMEjWTYNEywdfICOupvsQIPxjOy
 MdWO7h3zC3lT73sD0BRzZLwxNKOKFVmM/icgZ5Luk3UsAX+q7DXhDK5SbORpQumBT5K6
 ookA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797861921; x=1798466721; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XKr/1/f6eiD6LgTPw4YwRZqVmF6VJ/aXZ8KM8aElz4w=;
 b=Z5GSeZxXEAGkUEkocyIQdqULx1x+ug6R4g8AkpcH11TF+tccN4c+Io8S2iOTfo8i8d
 FQqHFI9jKaGzxDgB+FUbC4EHO4aD2kjzBArZO0mFXL9JZcxWb/TFiJBkHaPyyVQig6a0
 avT/dV86HG08Z7B4wq43Af8zpC/BwficeZPjwdx3GmtL7RKLR4ZFEqcOt2+Usf/lWp4u
 mSV/GL4a3SN4/QPxB1gEXp2jaI+lk/gpPIJr4IIStWyyDMRjNJ3gFFUfC8oSBS5xquw2
 IixCnUkMEUllz7vbz3mtYbMl88t/6K94SNnPt5UOP2xaUXJb66qZybF3OEEJi6jYPUCr
 UwgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861921; x=1798466721;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XKr/1/f6eiD6LgTPw4YwRZqVmF6VJ/aXZ8KM8aElz4w=;
 b=J0rz8He3hlW5dZrhZZRbysFxuLhl3Qq+hrRDvB376BBU2D1/mgD1DjzIavzIZy6atK
 2y+3WdbknH5kwue/wZstaMIBdyHLWaYyLdkOFfnf9Ols3pod3+EE7nPiE5PQeDE01Djd
 k3+z4V5pzEDTiH2zRu4n8NoTxMl0FOIlqkjE5h1pA8FGs0UWoQTbC0VdwVeaF5hiuUSr
 QnhJUCvst0XcymnqWJ1dUXi2VvATWeL+DvEEK/1/UfQ/Ip3B32V6qyDDaRLRqHOxavIi
 9Fp4p3nAqtfoibboLV06/TDCG7BUFrqBeuDQGqoJLIhdv5OuShnl3O0XLO++jMYZdFJb
 S/Cg==
X-Gm-Message-State: AB4q+uEAiG8ij6/QOFCW9VEXUbzaw5LWS7jkiOsWsUI2f6MMLSwrcbl6
 gJqfaU4t/wUxtFF1Vy12AEvxjCbCz0lxnI/Tw5UoTE0gtyU4NONezT8a+zcGDVq+aI6MrOG6XX4
 w/hQ7yW2HzZ7zTiObVp2qrLI9jSnRhZ6oQw==
X-Gm-Gg: AZFdTZe/+W/ENKkHY9s0aeSw21ycbqkPEETe2VTV/hEvL0QmNKXh8M7kNjxuRTDVzR5
 TrACgK2gPW2M+E39ObXR/x0hqQFMiT0RjabDhXftns/Atve6cjkTWnfionYkXmZka0wMh9MG1uO
 k+ieIqtsbOHqo7cqkwpIbD96HbGZmestKCOSKyFYi+Q5qB75sh7XoET8wFFVLU+L8Rj61/aPO0i
 qsgZ6OOy0OMaukoyAE6Y4v9LySSt2fjfINaYHDGVwpCztozWIKdlBnWImZpHHBQXSroUGOGQbyi
 Ys+7aOBN6NqboUx2sKVh/yQimqnJZ0oUoKzwwTIAhCzvaCMzf07PYVOvEkVMyHD8J5P4R0nj43Q
 f71DrFx3dFOdJtSXkto68UteCEUH60IeYn02K4nUAfQCKzvrkhHyMxTSc+dDJfYZl0wm+sldCEe
 4XQR+ASONbQQ==
X-Received: by 2002:a17:907:72c5:b0:c25:afb6:2d91 with SMTP id
 a640c23a62f3a-c599c20066bmr433013066b.2.1797861921294; Mon, 21 Dec 2026
 06:05:21 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 08:05:19 -0600
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 14:03:20 +0000
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <ayGoxLQWpzYi0-Cl@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <ayGoxLQWpzYi0-Cl@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:05:19 -0600
X-Gm-Features: Aa3M54ptqYijy2FXIul4oJyS2E98uWXQ5Rp3xdDlND-leu7GbPGuQhOYf6Iosw0
Message-ID: <CAKcchauOj13YQLA2TGGKkcg-WY7=corb3W7Emy7JPAGZ_-xEjw@mail.gmail.com>
To: frank@lichtenheld.com
Content-Type: multipart/mixed; boundary="0000000000002cd5cd06632559d3"
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfe12-000000003pd-0CIo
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

--0000000000002cd5cd06632559d3
Content-Type: multipart/alternative; boundary="0000000000002cd5cc06632559d1"

--0000000000002cd5cc06632559d1
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

You asked on 2438 for a unit test. v2 with one is attached, with the
same Change-Id.

To make delete_all_dhcp_fo() callable from a test, I moved it unchanged
from options.c to options_util.c, next to the other PUSH_UPDATE helpers,
and declared it in options_util.h. The new test in test_misc builds an
env set with runs of adjacent dhcp-options, one of them at the head of
the list, plus entries that must stay: a foreign_option that is not a
dhcp-option, and a normal variable whose value looks like one. It checks
what is left and foreign_option_index. It runs once with an env set that
owns its entries, like
https://www.google.com/url?q=http://c2.es&source=gmail&ust=1797948199950000&sa=E,
and once with a gc_arena. For that,
test_misc now also links env_set.c, run_command.c and
mock_win32_execve.c, as the user_pass test does.

I checked that the test catches both problems: with the old loop it
fails because an old entry is left behind, and with the new loop but
without the frees, LeakSanitizer reports the leak. With the fix it
passes under ASan. make check passes except t_net.sh (no dummy interface
here), cmake/ctest passes, and the server and client test from v1 still
shows only the new values after an update or removal.

Regards,
Robson

On Tue, Dec 15, 2026 03:53 PM, Frank Lichtenheld <frank@lichtenheld.com>
wrote:

> On Mon, Dec 14, 2026 at 10:19:30AM -0600, Robson Pereira wrote:
> > Hi,
> >
> > This fixes GitHub #1174. When a PUSH_UPDATE replaces or removes
> > --dhcp-option, delete_all_dhcp_fo() skips every second foreign_option_*
> > in a row. The --up script that runs after the update then still gets
> > some of the old values: an old WINS server next to the new one, or
> > still there after "-dhcp-option". The removed items were also never
> > freed.
>
> Put into Gerrit as https://gerrit.openvpn.net/c/openvpn/+/2438
>
> Regards,
> --
>   Frank Lichtenheld
>

--0000000000002cd5cc06632559d1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Frank,<br><br>You asked on 2438 for a unit=
 test. v2 with one is attached, with the<br>same Change-Id.<br><br>To make =
delete_all_dhcp_fo() callable from a test, I moved it unchanged<br>from opt=
ions.c to options_util.c, next to the other PUSH_UPDATE helpers,<br>and dec=
lared it in options_util.h. The new test in test_misc builds an<br>env set =
with runs of adjacent dhcp-options, one of them at the head of<br>the list,=
 plus entries that must stay: a foreign_option that is not a<br>dhcp-option=
, and a normal variable whose value looks like one. It checks<br>what is le=
ft and foreign_option_index. It runs once with an env set that<br>owns its =
entries, like <a href=3D"https://www.google.com/url?q=3Dhttp://c2.es&amp;so=
urce=3Dgmail&amp;ust=3D1797948199950000&amp;sa=3DE">https://www.google.com/=
url?q=3Dhttp://c2.es&amp;source=3Dgmail&amp;ust=3D1797948199950000&amp;sa=
=3DE</a>, and once with a gc_arena. For that,<br>test_misc now also links e=
nv_set.c, run_command.c and<br>mock_win32_execve.c, as the user_pass test d=
oes.<br><br>I checked that the test catches both problems: with the old loo=
p it<br>fails because an old entry is left behind, and with the new loop bu=
t<br>without the frees, LeakSanitizer reports the leak. With the fix it<br>=
passes under ASan. make check passes except t_net.sh (no dummy interface<br=
>here), cmake/ctest passes, and the server and client test from v1 still<br=
>shows only the new values after an update or removal.<br><br>Regards,<br>R=
obson</div></body></html><br><div class=3D"gmail_extra"><div>On Tue, Dec 15=
, 2026 03:53 PM, Frank Lichtenheld &lt;<a href=3D"mailto:frank@lichtenheld.=
com">frank@lichtenheld.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>On Mon, Dec 14, 2026 at 10:19:30AM -0600, Robson Pereira wrote:<br>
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
</blockquote></div></div>

--0000000000002cd5cc06632559d1--
--0000000000002cd5cd06632559d3
Content-Type: text/x-patch; charset="UTF-8"; 
	name="0001-options-remove-every-pulled-dhcp-option-from-the-scr.patch"
Content-Disposition: attachment; 
	filename="0001-options-remove-every-pulled-dhcp-option-from-the-scr.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: d6de3cea4f6b8844_0.1

RnJvbSA1YWU4MzA4NmU1ODlhN2ViZDM5YzYyNTNmZWYxMTU5Y2IyMDM1MjRjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2Jzb24gUGVyZWlyYSA8cm9ic29uYXB3b3JrQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAxNCBEZWMgMjAyNiAxNTozNjowMCArMDAwMApTdWJqZWN0OiBbUEFUQ0gg
djJdIG9wdGlvbnM6IHJlbW92ZSBldmVyeSBwdWxsZWQgZGhjcC1vcHRpb24gZnJvbSB0aGUgc2Ny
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
dnBuL29wdGlvbnNfdXRpbC5jCmluZGV4IDIzZmRhYzdmLi5mMzJmZDliMCAxMDA2NDQKLS0tIGEv
c3JjL29wZW52cG4vb3B0aW9uc191dGlsLmMKKysrIGIvc3JjL29wZW52cG4vb3B0aW9uc191dGls
LmMKQEAgLTMxMywzICszMTMsNDIgQEAgYXBwbHlfcHVsbF9maWx0ZXIoY29uc3Qgc3RydWN0IG9w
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
cHRpb25zX3V0aWwuaCBiL3NyYy9vcGVudnBuL29wdGlvbnNfdXRpbC5oCmluZGV4IDUyMjZhNmY0
Li4yNmEwYjhhNyAxMDA2NDQKLS0tIGEvc3JjL29wZW52cG4vb3B0aW9uc191dGlsLmgKKysrIGIv
c3JjL29wZW52cG4vb3B0aW9uc191dGlsLmgKQEAgLTExNCw0ICsxMTQsMjAgQEAgYm9vbCBhcHBs
eV9wdWxsX2ZpbHRlcihjb25zdCBzdHJ1Y3Qgb3B0aW9ucyAqbywgY2hhciAqbGluZSk7CiAgKi8K
IGJvb2wgY2hlY2tfcHVzaF91cGRhdGVfb3B0aW9uX2ZsYWdzKGNoYXIgKmxpbmUsIGludCAqaSwg
dWludDY0X3QgKmZsYWdzKTsKIAorI2lmICFkZWZpbmVkKF9XSU4zMikgJiYgIWRlZmluZWQoVEFS
R0VUX0FORFJPSUQpCisvKioKKyAqIFJlbW92ZSBldmVyeSBwdWxsZWQgLS1kaGNwLW9wdGlvbiBm
cm9tIHRoZSBzY3JpcHQgZW52aXJvbm1lbnQsIHdoZW4gYQorICogUFVTSF9VUERBVEUgcmVwbGFj
ZXMgb3IgcmVtb3ZlcyAtLWRoY3Atb3B0aW9uLgorICoKKyAqIERlbGV0ZXMgYWxsIFxjIGZvcmVp
Z25fb3B0aW9uX04gZW50cmllcyBvZiBccCBlcyB3aG9zZSB2YWx1ZSBzdGFydHMKKyAqIHdpdGgg
ImRoY3Atb3B0aW9uICIgYW5kIGRlY3JlbWVudHMgXGMgby0+Zm9yZWlnbl9vcHRpb25faW5kZXgg
b25jZSBmb3IKKyAqIGVhY2ggb2YgdGhlbS4gIFJlbW92ZWQgZW50cmllcyBhcmUgZnJlZWQgaWYg
XHAgZXMgb3ducyB0aGVtCisgKiAoXGMgZXMtPmdjIGlzIE5VTEwpLgorICoKKyAqIEBwYXJhbSBv
ICAgdGhlIG9wdGlvbnMgd2hvc2UgZm9yZWlnbl9vcHRpb25faW5kZXggaXMgYWRqdXN0ZWQKKyAq
IEBwYXJhbSBlcyAgdGhlIGVudmlyb25tZW50IHNldCB0byBjbGVhbiB1cAorICovCit2b2lkIGRl
bGV0ZV9hbGxfZGhjcF9mbyhzdHJ1Y3Qgb3B0aW9ucyAqbywgc3RydWN0IGVudl9zZXQgKmVzKTsK
KyNlbmRpZgorCiAjZW5kaWYgLyogaWZuZGVmIE9QVElPTlNfVVRJTF9IXyAqLwpkaWZmIC0tZ2l0
IGEvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFtIGIvdGVzdHMvdW5pdF90ZXN0
cy9vcGVudnBuL01ha2VmaWxlLmFtCmluZGV4IGRlNDk4ZDI2Li45YWViZWIzMiAxMDA2NDQKLS0t
IGEvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL01ha2VmaWxlLmFtCisrKyBiL3Rlc3RzL3VuaXRf
dGVzdHMvb3BlbnZwbi9NYWtlZmlsZS5hbQpAQCAtNDA4LDE0ICs0MDgsMTcgQEAgbWlzY190ZXN0
ZHJpdmVyX1NPVVJDRVMgPSB0ZXN0X21pc2MuYyBcCiAJdGVzdF9zY2hlZHVsZS5jIHRlc3Rfc2No
ZWR1bGUuaCBcCiAJbW9ja19tc2cuYyB0ZXN0X2NvbW1vbi5oICBcCiAJbW9ja19nZXRfcmFuZG9t
LmMgXAorCW1vY2tfd2luMzJfZXhlY3ZlLmMgXAogCSQodG9wX3NyY2Rpcikvc3JjL2NvbXBhdC9j
b21wYXQtc3RybGNweS5jIFwKIAkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL2J1ZmZlci5jIFwK
KwkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL2Vudl9zZXQuYyBcCiAJJCh0b3Bfc3JjZGlyKS9z
cmMvb3BlbnZwbi9vcHRpb25zX3V0aWwuYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9z
c2xfdXRpbC5jIFwKIAkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL3dpbjMyLXV0aWwuYyBcCiAJ
JCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9wbGF0Zm9ybS5jIFwKIAkkKHRvcF9zcmNkaXIpL3Ny
Yy9vcGVudnBuL2xpc3QuYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9vdGltZS5jIFwK
KwkkKHRvcF9zcmNkaXIpL3NyYy9vcGVudnBuL3J1bl9jb21tYW5kLmMgXAogCSQodG9wX3NyY2Rp
cikvc3JjL29wZW52cG4vc2NoZWR1bGUuYyBcCiAJJCh0b3Bfc3JjZGlyKS9zcmMvb3BlbnZwbi9z
aXBoYXNoLmMgXAogCSQodG9wX3NyY2Rpcikvc3JjL29wZW52cG4vc2lwaGFzaF9yZWZlcmVuY2Uu
YyBcCmRpZmYgLS1naXQgYS90ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMgYi90
ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMKaW5kZXggYWVhNDBmMGUuLjA2NDJk
MTFiIDEwMDY0NAotLS0gYS90ZXN0cy91bml0X3Rlc3RzL29wZW52cG4vdGVzdF9taXNjLmMKKysr
IGIvdGVzdHMvdW5pdF90ZXN0cy9vcGVudnBuL3Rlc3RfbWlzYy5jCkBAIC00NSw2ICs0NSw3IEBA
CiAjaW5jbHVkZSAid2luMzItdXRpbC5oIgogI2VuZGlmCiAjaW5jbHVkZSAidGVzdF9zY2hlZHVs
ZS5oIgorI2luY2x1ZGUgImVudl9zZXQuaCIKIAogc3RhdGljIHZvaWQKIHRlc3RfY29tcGF0X2x6
b19zdHJpbmcodm9pZCAqKnN0YXRlKQpAQCAtNTUwLDYgKzU1MSw5MSBAQCB0ZXN0X3NpZF9oYXNo
X2xpc3Qodm9pZCAqKnN0YXRlKQogICAgIGdjX2ZyZWUoJmdjKTsKIH0KIAorI2lmICFkZWZpbmVk
KF9XSU4zMikgJiYgIWRlZmluZWQoVEFSR0VUX0FORFJPSUQpCisvKiBDb3VudCB0aGUgZW50cmll
cyBvZiBlcywgYW5kIHRob3NlIHRoYXQgYXJlIHB1bGxlZCBkaGNwLW9wdGlvbnMgKi8KK3N0YXRp
YyB2b2lkCitjb3VudF9lbnYoY29uc3Qgc3RydWN0IGVudl9zZXQgKmVzLCBpbnQgKnRvdGFsLCBp
bnQgKmRoY3ApCit7CisgICAgKnRvdGFsID0gMDsKKyAgICAqZGhjcCA9IDA7CisgICAgZm9yIChj
b25zdCBzdHJ1Y3QgZW52X2l0ZW0gKmUgPSBlcy0+bGlzdDsgZTsgZSA9IGUtPm5leHQpCisgICAg
eworICAgICAgICAoKnRvdGFsKSsrOworICAgICAgICBpZiAoc3Ryc3RyKGUtPnN0cmluZywgIj1k
aGNwLW9wdGlvbiAiKSkKKyAgICAgICAgeworICAgICAgICAgICAgKCpkaGNwKSsrOworICAgICAg
ICB9CisgICAgfQorfQorCitzdGF0aWMgdm9pZAorY2hlY2tfZGVsZXRlX2FsbF9kaGNwX2ZvKHN0
cnVjdCBlbnZfc2V0ICplcykKK3sKKyAgICBzdHJ1Y3Qgb3B0aW9ucyBvOworICAgIENMRUFSKG8p
OworCisgICAgLyogZW52X3NldF9hZGQoKSBwcmVwZW5kcywgc28gdGhlIGxpc3QgaG9sZHMgdGhl
c2UgaW4gcmV2ZXJzZSBvcmRlcjoKKyAgICAgKiBydW5zIG9mIGFkamFjZW50IGRoY3Atb3B0aW9u
cywgb25lIGF0IHRoZSBoZWFkIGFuZCBvbmUgYXQgdGhlIGVuZCAqLworICAgIHNldGVudl9zdHIo
ZXMsICJmb3JlaWduX29wdGlvbl8xIiwgImRoY3Atb3B0aW9uIFdJTlMgMTAuMTc0LjAuNTMiKTsK
KyAgICBzZXRlbnZfc3RyKGVzLCAiZGV2IiwgInR1bjAiKTsKKyAgICBzZXRlbnZfc3RyKGVzLCAi
Zm9yZWlnbl9vcHRpb25fMiIsICJkaGNwLW9wdGlvbiBXSU5TIDEwLjE3NC4wLjU0Iik7CisgICAg
c2V0ZW52X3N0cihlcywgImZvcmVpZ25fb3B0aW9uXzMiLCAiZGhjcC1vcHRpb24gTlRQIDEwLjE3
NC4wLjU1Iik7CisgICAgc2V0ZW52X3N0cihlcywgImZvcmVpZ25fb3B0aW9uXzQiLCAiZGhjcC1v
cHRpb24gTkJERCAxMC4xNzQuMC41NiIpOworICAgIC8qIG5vdCBhIHB1bGxlZCBkaGNwLW9wdGlv
biwgbXVzdCBiZSBrZXB0ICovCisgICAgc2V0ZW52X3N0cihlcywgImZvcmVpZ25fb3B0aW9uXzUi
LCAiZGhjcC1vcHRpb25YIDEwLjE3NC4wLjU3Iik7CisgICAgc2V0ZW52X3N0cihlcywgImNvbW1l
bnQiLCAiZGhjcC1vcHRpb24gV0lOUyAxMC4xNzQuMC41OCIpOworICAgIHNldGVudl9zdHIoZXMs
ICJmb3JlaWduX29wdGlvbl82IiwgImRoY3Atb3B0aW9uIERPTUFJTiBleGFtcGxlLm9yZyIpOwor
ICAgIG8uZm9yZWlnbl9vcHRpb25faW5kZXggPSA2OworCisgICAgaW50IHRvdGFsLCBkaGNwOwor
ICAgIGNvdW50X2VudihlcywgJnRvdGFsLCAmZGhjcCk7CisgICAgYXNzZXJ0X2ludF9lcXVhbCh0
b3RhbCwgOCk7CisgICAgYXNzZXJ0X2ludF9lcXVhbChkaGNwLCA2KTsKKworICAgIGRlbGV0ZV9h
bGxfZGhjcF9mbygmbywgZXMpOworCisgICAgY291bnRfZW52KGVzLCAmdG90YWwsICZkaGNwKTsK
KyAgICBhc3NlcnRfaW50X2VxdWFsKHRvdGFsLCAzKTsKKyAgICBhc3NlcnRfaW50X2VxdWFsKGRo
Y3AsIDEpOyAvKiB0aGUgImNvbW1lbnQiIGVudHJ5ICovCisgICAgYXNzZXJ0X2ludF9lcXVhbChv
LmZvcmVpZ25fb3B0aW9uX2luZGV4LCAxKTsKKyAgICBhc3NlcnRfc3RyaW5nX2VxdWFsKGVudl9z
ZXRfZ2V0KGVzLCAiZGV2IiksICJkZXY9dHVuMCIpOworICAgIGFzc2VydF9zdHJpbmdfZXF1YWwo
ZW52X3NldF9nZXQoZXMsICJmb3JlaWduX29wdGlvbl81IiksCisgICAgICAgICAgICAgICAgICAg
ICAgICAiZm9yZWlnbl9vcHRpb25fNT1kaGNwLW9wdGlvblggMTAuMTc0LjAuNTciKTsKKyAgICBh
c3NlcnRfc3RyaW5nX2VxdWFsKGVudl9zZXRfZ2V0KGVzLCAiY29tbWVudCIpLCAiY29tbWVudD1k
aGNwLW9wdGlvbiBXSU5TIDEwLjE3NC4wLjU4Iik7CisgICAgZm9yIChpbnQgaSA9IDE7IGkgPD0g
NjsgaSsrKQorICAgIHsKKyAgICAgICAgY2hhciBuYW1lWzMyXTsKKyAgICAgICAgc25wcmludGYo
bmFtZSwgc2l6ZW9mKG5hbWUpLCAiZm9yZWlnbl9vcHRpb25fJWQiLCBpKTsKKyAgICAgICAgaWYg
KGkgIT0gNSkKKyAgICAgICAgeworICAgICAgICAgICAgYXNzZXJ0X251bGwoZW52X3NldF9nZXQo
ZXMsIG5hbWUpKTsKKyAgICAgICAgfQorICAgIH0KKworICAgIC8qIG5vdGhpbmcgbGVmdCB0byBy
ZW1vdmUgKi8KKyAgICBkZWxldGVfYWxsX2RoY3BfZm8oJm8sIGVzKTsKKyAgICBjb3VudF9lbnYo
ZXMsICZ0b3RhbCwgJmRoY3ApOworICAgIGFzc2VydF9pbnRfZXF1YWwodG90YWwsIDMpOworICAg
IGFzc2VydF9pbnRfZXF1YWwoby5mb3JlaWduX29wdGlvbl9pbmRleCwgMSk7Cit9CisKK3N0YXRp
YyB2b2lkCit0ZXN0X2RlbGV0ZV9hbGxfZGhjcF9mbyh2b2lkICoqc3RhdGUpCit7CisgICAgLyog
dGhlIGVudiBzZXQgb3ducyBpdHMgZW50cmllcywgYXMgYy0+YzIuZXMgZG9lczsgdGhlIHJlbW92
ZWQgb25lcworICAgICAqIG11c3QgYmUgZnJlZWQsIHdoaWNoIEFTYW4gYnVpbGRzIGNoZWNrIGZv
ciAqLworICAgIHN0cnVjdCBlbnZfc2V0ICplcyA9IGVudl9zZXRfY3JlYXRlKE5VTEwpOworICAg
IGNoZWNrX2RlbGV0ZV9hbGxfZGhjcF9mbyhlcyk7CisgICAgZW52X3NldF9kZXN0cm95KGVzKTsK
KworICAgIC8qIHRoZSBlbnRyaWVzIGJlbG9uZyB0byBhIGdjX2FyZW5hICovCisgICAgc3RydWN0
IGdjX2FyZW5hIGdjID0gZ2NfbmV3KCk7CisgICAgZXMgPSBlbnZfc2V0X2NyZWF0ZSgmZ2MpOwor
ICAgIGNoZWNrX2RlbGV0ZV9hbGxfZGhjcF9mbyhlcyk7CisgICAgZ2NfZnJlZSgmZ2MpOworfQor
I2VuZGlmIC8qIGlmICFkZWZpbmVkKF9XSU4zMikgJiYgIWRlZmluZWQoVEFSR0VUX0FORFJPSUQp
ICovCisKIGNvbnN0IHN0cnVjdCBDTVVuaXRUZXN0IG1pc2NfdGVzdHNbXSA9IHsKICNpZmRlZiBf
V0lOMzIKICAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3Rfd2luX3BhdGhfaW5fZGlyKSwKQEAgLTU2
MSw3ICs2NDcsMTAgQEAgY29uc3Qgc3RydWN0IENNVW5pdFRlc3QgbWlzY190ZXN0c1tdID0gewog
ICAgIGNtb2NrYV91bml0X3Rlc3QodGVzdF9saXN0KSwKICAgICBjbW9ja2FfdW5pdF90ZXN0KHRl
c3RfYXRvaV92YXJpYW50cyksCiAgICAgY21vY2thX3VuaXRfdGVzdChzY2hlZHVsZV90ZXN0KSwK
LSAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3Rfc2lkX2hhc2hfbGlzdCkKKyAgICBjbW9ja2FfdW5p
dF90ZXN0KHRlc3Rfc2lkX2hhc2hfbGlzdCksCisjaWYgIWRlZmluZWQoX1dJTjMyKSAmJiAhZGVm
aW5lZChUQVJHRVRfQU5EUk9JRCkKKyAgICBjbW9ja2FfdW5pdF90ZXN0KHRlc3RfZGVsZXRlX2Fs
bF9kaGNwX2ZvKSwKKyNlbmRpZgogfTsKIAogaW50Ci0tIAoyLjQzLjAKCg==
--0000000000002cd5cd06632559d3
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--0000000000002cd5cd06632559d3
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--0000000000002cd5cd06632559d3--

