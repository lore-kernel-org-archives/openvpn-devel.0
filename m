Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53400606A321
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IyXvdzr4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QZVV3q/i;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DgQMApyC;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/PdyLEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:
	MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=at0+Yr3X5KGwVqqeVTrStBwDRolPBzQIXo9JV9an6AE=; b=IyXvdzr4I5DuIp7VrxrW8zffn8
	Zav16/O6yvN9xW8Tqm5SzCTZj+uxIZx7IQzqQegvgi0kWMQw90GfZPuat9v/urPhOQP6Nc1r+N+od
	Zw4bE9DeovyVvk40lMwrpkSYvCRLYJJkw7dShR/8Vtm3lIS8C1WmG39HFULNUfQJ2dS0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdWan-000000000vY-1Oll;
	Tue, 15 Dec 2026 17:45:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <robsonapwork@gmail.com>) id 1xdWaa-000000000vL-1XL9
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:45:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:
 MIME-Version:References:In-Reply-To:From:Sender:Reply-To:
 Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
 List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
 List-Owner:List-Archive; bh=3ow2ttEdQfnHKwhhM0tR3B8xtToV2LkHSszpJAe5084=; b=Q
 ZVV3q/iZaB8EpKuy+kfOT9/acVXk+JEvbp6Orzmf6Y8cXKYZn0+sOXt0e4NfJKe2Wh+XEGggTr4bb
 N5TOWfJvhO8kGP7QK7uhckVAFMmbK0K/icv+wuj9MgdNOgDmVbslqVapkd5nYmy5ejO1HxBhYYxq1
 u3Qwraf1QMNRql5A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:MIME-Version:References:
 In-Reply-To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3ow2ttEdQfnHKwhhM0tR3B8xtToV2LkHSszpJAe5084=; b=DgQMApyC3NWK9YjJfBtb+IUBeD
 gqfHYOCATmfz7aNzsmpBegiBO4VPJdAaqfnpZL3poPlwJih5nbCjIHH4YndNJo2uW3a9uz7Gxi/a9
 BhrWlbHcUBUny1Cqkmlw4Kamr1ppxXHQZL11j4fMwFVBfeKKPmgDdcV/xfFQUqKUoTBY=;
Received: from mail-ej1-f48.google.com ([209.85.218.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdWaW-000000007mm-0dAf for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 17:45:24 +0000
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c554563b826so212547666b.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 09:45:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797356713; cv=none;
 d=google.com; s=arc-20260327;
 b=IT5vaq9par3NDYliAz+afBp2mydo48mkWNfhh1U7qQ87IrOz/cJ6w4tWm+gQsKVpBd
 4ZSp81g9YaJqnBmCumf07YHRGvbsCWWc6H2pIMDiyiOUry9YvmT1OBv28vtSvJWfZCIB
 RpR8BRS9/6Lxw0oFRA++ymQTjQPizdEfZI/5RV9zPJaLWBE690O7f1u8PUamrjJjj6uD
 L/Y/1CWNczB053q1vUAtjBTmdR3PVw73vdOnBcV0FefrD1bcPNAjU6UGKWMWoXchymDn
 1WE+MiXSr1l+PGfyaaC2idDQW/43sCNqnfFb/5o7EWrC6WNI1uS9htY6UzSllLFELhMx
 vK+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=3ow2ttEdQfnHKwhhM0tR3B8xtToV2LkHSszpJAe5084=;
 fh=D3P/fcWLoOzIdcuAVEkvDmBWvYXtPIckBT7hBp7YjQg=;
 b=XAplqd1qsrmLbw84Y5PxvJwg0kS0cofYptjOERHY9Rt3AsSh9+ZsYwIGwWejBmgY4E
 ElLMU/zS3lUWj9y4aw9F23mlvZjNjoiVVkmbwnFWzzAYMmOF5gBgvnF9GJJS2rj1uBUt
 p/hkL/qBfYxrBR5SNd88aBJugscB1CtRISQB47JRwmwRUAi5DkPO2ZZW5/1Ac80NP9mC
 WTgfKBguZ3AEsyKzScDfQYPQoOPTRNlQGEB1qE+Hj13ZcfFTQvgHeIl/Za5gVCd3NZXP
 uPun4iOMigH4cB//W0gjPJ7eKwPjIIe7HaMS9MYOkYbtPpQZBj5hxhQBzVTR/QNKaJwM
 vu/A==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797356713; x=1797961513; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3ow2ttEdQfnHKwhhM0tR3B8xtToV2LkHSszpJAe5084=;
 b=T/PdyLEYzxLeHaTTZWZ7aiLW0C7M/lCxDy5WZKiLkRELIU9Dw0OMfpLLQ+eKfhXNDV
 YW0O2n38yEIBnbdwFiwHUgwTDlHVlgEZDjeb4V0BeSVQnhKupKE4Z7Bwn1/jEukWtwEy
 GgoK4Mqyxt+pQpYqBO1Yfx8avbcaqUoFYbocybUGekJNGLMXc4laznJP7a/RnR1aUZjH
 DZbgcQr+FrbtegSGCW2M1Sza8vTXPjbxIdDiQjWeARekQPvuJ0x/NzRAU0OC3f0BzAxf
 kZgKs2AR6vEihz9mteWJ//bEyteOWLUTsFvBfY9oPuS5wLoNLJs+2xW0iaUN0BuQYTX0
 I+JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797356713; x=1797961513;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3ow2ttEdQfnHKwhhM0tR3B8xtToV2LkHSszpJAe5084=;
 b=TcqWWQcrddIIEo9qKoxzRypO7DN56ER/6bWyJitWnxxtAqLwpcMeUey7LMTHZTiljE
 zG3B2x2LWQjcHxdaQr9pH58aAIb02oPsXTmEiIyxFGkAZPuZOvHATZ6qe0T7VKAYdR6j
 Wj2PGCeFdx9zGEWAGGwon2Bu20hKjdDID6dfMPsGWiIdRwcrG8r219jtUSdPF6690toU
 H/GMKg2sGGZbbJy/GBMos0ucg7EDvx8T0++PfhRhem6iLJFqvBtwH2Cn6y6pQbLScIoJ
 oRp4OZd9usV4z1gHUHwvFyBfzaGiyA6JZHgsaWMkF+k7kdw9if3vR4R+9framrjkPZM3
 cO/w==
X-Gm-Message-State: AB4q+uGUQNbLJNsLojvl+xl2ItAgShtZMciolgjH5+7nI6qtDXO7NqoA
 H3E32Xzc9tACIusP5XixpqLCiHGbSJTWwPznNT3SoJroODzp1Pq5whDzz7AW5zCqMIzeo/yv/kD
 st4zwRGP9WgPpQcFMtCnFPKg8HNLhM1+2Kg==
X-Gm-Gg: AZFdTZedOGLyedYfKWHnrKew4jJZnNP4aywCCkd3duwCzw9FndlV+a3PPXApRwZX6vi
 Or7XGSsBIcM0mo11JTPcVrcJoYuhulS2MU6DJ1qfD6GgJi2qLREALh4fCFznr0FokHjVqcJOAns
 hnhyA8kbUv5Ikk1CQhXAqLY/0By6WMd1gHHtgKiQQ7pbchKXMeHJEF5cz5sRoG9Q9gvHRNDgi53
 iVTI4uc0G3+ob7bv+p4uYnNLX3vwtE5jmuh69+QlEzb8xaB3XuOIsse0ZfeyQ0oExCHsgcjS+rr
 8sCd61BMGgHPZtCPm8f9CiKeOshWNzdCM7PKbYWrliKm35Y0nIHr8EtHa9AYibQa/J2x0okVOyw
 dU1XEseon70twAWfPnjoxRd1KDlsBUJ4dO+K28dF3gQqqf3YbaDWFFJZEYyfpENdkhCJUugWUYE
 EhcCZ5/5eo+34gz62Y9Ino65kQEi2yEcts
X-Received: by 2002:a17:907:660a:b0:c52:58b1:aae4 with SMTP id
 a640c23a62f3a-c564b36eaeamr292023666b.21.1797356713304; Tue, 15 Dec 2026
 09:45:13 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 12:45:12 -0500
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 09:45:12 -0800
From: Robson Pereira <robsonapwork@gmail.com>
In-Reply-To: <ayFJph_7zL1fbW2A@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
References: <ayFJph_7zL1fbW2A@flichtenheld-TUXEDO-InfinityBook-S-15-17-Gen7>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:45:12 -0500
X-Gm-Features: Aa3M54o5CJvmkJ7qXp3IUL_J0C45c-e3VPk7LflfYK1D6ziOSRIuBxgd7QwuNlk
Message-ID: <CAKcchasPHyWtrvJNrXP8_xWwCO6xiZ6RUYvkiyJ9jVcVo+HsJA@mail.gmail.com>
To: frank@lichtenheld.com
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdWaW-000000007mm-0dAf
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
Content-Type: multipart/mixed; boundary="===============2408351869819415292=="
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2408351869819415292==
Content-Type: multipart/alternative; boundary="0000000000006e66990662afb8ba"

--0000000000006e66990662afb8ba
Content-Type: text/plain; charset="UTF-8"

Hi Frank,

Thanks for taking a look. Please go ahead and push it to Gerrit, that works
best for me. I'll follow the review there and address any comments.

Thanks,
Robson

On Tue, Dec 15, 2026 09:07 AM, Frank Lichtenheld <frank@lichtenheld.com>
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
> Could you submit your patches to https://gerrit.openvpn.net/ as well?
> This is not strictly required for patch submissions but provides our CI
> integration. If you prefer not to then I can also push it there to get
> the test builds done. Just let me now.
>
> Regards,
> --
>   Frank Lichtenheld
>

--0000000000006e66990662afb8ba
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Frank,<br><br>Thanks for taking a look. Pl=
ease go ahead and push it to Gerrit, that works best for me. I&#39;ll follo=
w the review there and address any comments.<br><br>Thanks,<br>Robson</div>=
</body></html><br><div class=3D"gmail_extra"><div>On Tue, Dec 15, 2026 09:0=
7 AM, Frank Lichtenheld &lt;<a href=3D"mailto:frank@lichtenheld.com">frank@=
lichtenheld.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, =
Dec 14, 2026 at 10:19:30AM -0600, Robson Pereira wrote:<br>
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
Could you submit your patches to <a href=3D"https://gerrit.openvpn.net/" re=
l=3D"noreferrer" target=3D"_blank">https://gerrit.openvpn.net/</a> as well?=
<br>
This is not strictly required for patch submissions but provides our CI<br>
integration. If you prefer not to then I can also push it there to get<br>
the test builds done. Just let me now.<br>
<br>
Regards,<br>
-- <br>
=C2=A0 Frank Lichtenheld<br>
</blockquote></div></div>

--0000000000006e66990662afb8ba--


--===============2408351869819415292==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2408351869819415292==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2408351869819415292==--

