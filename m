Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B01606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=DI3sCCrd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kadZhWnW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X8LEdIjs;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bBrSIhsC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=bJZ+dRJP8jmH64cSqYG9Ya7QeZ5auRt+LK3VBOFiqso=; b=DI3sCCrdFZjCWWMFb9P1tqGDxd
	wg39G6hMCLgj0Y3p5PbcPp8ZhObm5fYLKR1GXVfCaSWemXK5oswatobdy08eR5uqe3Yow9qHw2EOV
	MKxeG8tEs859BJgm/KYs9tEkOcVmyOpiXmToRpwlKhniYpCcHFcz7g06wv+ZJBPPXHLI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgwzB-000000000C4-1BdB;
	Fri, 25 Dec 2026 04:32:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgwzA-000000000Bu-1dBh
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 04:32:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e3fevwOUC0Mb9TucZM59Vk1B0wdy0V+txvJZgwzrmpY=; b=kadZhWnWikzMe0XdHBQAqXZ9cj
 pwpfKsrL3di7pNXlDc0jAKCJ7VLs3BWCLUt1ZJ9MeiGevgTwjlkzdLo3Alc5KEabT99CwtXM3rNeq
 xexnxRO5JeE+eNYj8/BKkGnSEMDzIihKD6nEweAE1vpmyj3gktWxeiRWWym3x2aZ6pyY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=e3fevwOUC0Mb9TucZM59Vk1B0wdy0V+txvJZgwzrmpY=; b=X8LEdIjsiCX4H1pg+Ik5topdTI
 bIfnAODQw7wPdzHR+7hDlhCea8skwgB3ypzU+Sd76+vObb3GQp8Mz8cTBARt99o73+A9td4b9UbEa
 oW+Biiuq1Mbox1WyxBPw0uiXFJrwGvceJdU8VvKUZ2nHmBNFg92OZtJ1owQbWJBb1n/0=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgwz9-000000003gZ-2OkZ for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 04:32:56 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so22498065e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 24 Dec 2026 20:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798173169; x=1798777969; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=e3fevwOUC0Mb9TucZM59Vk1B0wdy0V+txvJZgwzrmpY=;
 b=bBrSIhsC9tNE2cLHFLpdTuy18nikmV0GbjniNnUfgkPqOPMZ8oeJrBrWKIeHe+vFVX
 MK7rBcTm4yzFSMa8wpeMEKcX/Voen7/4qLE5Jb7SbYv3PHeNLfrfVqUuXD2iFJ7e3sH8
 tQQQ2cFWSbwBlnyuJ07RH7yPBqGt7wRZgr9rMeVbURBU/12EocBHi9O0QxtqNgsDctRe
 HvYPgPmYukusBzARH/sjfp/bvcneFww+uIix5MMFbL6dfY3w9mWdkhHkfLOAp0U6q7UN
 62BNVeIMgQE+xuITsNBKiZq+VSBmBVRU6M0KmL1YLBREJzFTd4mcKXrM1Yk88HE5AiTf
 4zCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798173169; x=1798777969;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e3fevwOUC0Mb9TucZM59Vk1B0wdy0V+txvJZgwzrmpY=;
 b=DCHXhgeXgJLoFAVZ+MLYPbA0VTFTXQPGCHXhSDZ0sNbdqq21qcJD8PrXfmLCAvFdse
 ebmgchRt2C7QcgypZIYIGYf40rx9W/YSgPbuDez7BeYD9+kQIuBx//khUDEeAXmM6wCU
 fCC5cCx0gpvLpvwMmD45SSvuLhp6XxRNYXZtgvx44LW0cwLZti/051gpUHVSDgzw+O5e
 pbXo87FLuQKNi1oV0IFoDsZ5oAV/lQ7ezZy6aNPo99pNpesy/99QJnrRfUeVu2vTQ4Nv
 P50K/RtbvXPY0tGhAOIqzbBSKRG2QPYf4NwT8nQEghI1HHeOyzCXnwFClLnhecVw5a+v
 sE5Q==
X-Gm-Message-State: AB4q+uGd8wYRJfLljenv6SIaWPpnyAUaotGp+UtUJiXl4ih8K8w/9lPo
 xM4JmitAA/NRXlEhTqF3tkvLS7CmIL5Mw/o/+CXVBR/vOH1Szu4W1zdosukgWA1s0ArHQSqpsDv
 ZhbwfrQOKsTXO4BZ/dHoXg2smOCrTXEOpdFRb8Kqj8SQlmahDcJdVWxJ2IY5KYkhj6966ItHZJh
 ShY+NGrw==
X-Gm-Gg: AZFdTZcOumM884WWZRwiNXqaaHbDNhYzXb+CEjYHuIu6jzV6ZMWa8YJQJHC21DPnnbk
 cGwtySNflKnYVywCAlwONSG4wae1T3U+BaKi8gSePDNPAwJcptU4/TyHeboQlrZMduNTN4xLOrI
 HS1PvkUJQue2NkrhtLrJl69TWnNXIR5nSTQwPNnFecDfds5BgxQDKoe6wZ/KTkvXVCepLTwuusS
 xUuHXmpKpAjUXvDC8AOpiee3/qdY0khuP5qtskhLxKUKEMS/A3eRsG/6s5TdXxkn8AoI/vlR+Sw
 glEcPfXNrIOc3FYOnQDjy2t/i6+pZWj2E0PRF4DI9jScQVe9BOxSWovn1dAKF9LML1FLcXhp7B3
 P3ZaSYJxk8ymIqpYOEU0vg/VO+t/7+8BG8hwLbq59A0yqe5rHQcRhzlqZWmv/n0Moy/VmafdAo3
 f386rRzFU8LgQ9p/r0cmSIFe+ky+Q9EZAAYqB0y5xbnX9aKzDDfRPC1y+EupDmzzTi/2VhFJdNw
 h6mCXrJASvhB4Zf4fieI41YDLFW8vBhMCYhcPFDDJdsyO8N3FNuFOkc1xZhTlv1dlC4PYy9JQ44
 7yXMLsxft7LdOtnFgjZROU4LpDXcsdNSN453ZznvuUSjqdYn+FFMV8JbjRhdfYawKjyetMCdM/t
 pyipvDjZUlhH8ExgkRGobOdsue9gd1WLhvH5d6oTEnJSBZGFI9XZsC1Ggrc5GNtvjX4xpLxrswh
 Gs2d/eUzbrRUHL4Z0Z9gLZXHAvZ1Iw9wYxCsPW1yg=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id
 5b1f17b1804b1-4bdcf896660mr169957095e9.15.1798173168813; 
 Thu, 24 Dec 2026 20:32:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm332332365e9.3.2026.12.24.20.32.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 20:32:48 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 04:32:48 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I99819f9982be9a7bb35fd436ce2ca26c454afb28
X-Gerrit-Change-Number: 2476
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2476?usp=email>
X-Gerrit-Commit: 3ecf4c558db17ef4fa6c8092e5266f17ed2dcfa3
References: <gerrit.1798173165000.I99819f9982be9a7bb35fd436ce2ca26c454afb28@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTczMTY1MDAwLkk5OTgxOWY5OTgyYmU5YTdiYjM1ZmQ0MzZjZTJjYTI2YzQ1NGFmYjI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <79dff4b76e4b4167634aa03b26d598159cc58fa8-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgwz9-000000003gZ-2OkZ
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: bound both
 --route-delay values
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
Content-Type: multipart/mixed; boundary="===============8872956322363918120=="
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8872956322363918120==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="odV3uPcFF4U="; charset=UTF-8

--odV3uPcFF4U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2476?usp=3Demail

to review the following change=2E
=


Change subject: options: bound both --route-delay values
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: bound both --route-=
delay values

--route-delay is in the pull permission mask, so a server can=
 push
"route-delay 1 2147483647"=2E  Both values were parsed with
positive_=
atoi(), which accepts everything up to INT_MAX, and do_up() and
do_update()=
 add them as interval_t, that is int:

  event_timeout_init(&c->c2=2Eroute_=
wakeup_expire,
                     c->options=2Eroute_delay + c->options=
=2Eroute_delay_window,
                     now);

The sum overflows, and e=
vent_timeout_init() clamps the wrapped negative
value to 0, so the longest =
window that can be asked for becomes no
window at all: the next check_add_r=
outes() finds route_wakeup_expire
already triggered and installs the routes=
 with ISC_ERRORS instead of
waiting for the interface to come up=2E

Reprod=
uced with a UBSan build (clang -fsanitize=3Dundefined,integer,
--enable-wer=
ror) and a loopback p2p pair, --route-delay 1 2147483647 on
one side:

  in=
it=2Ec:2394:59: runtime error: signed integer overflow:
  1 + 2147483647 ca=
nnot be represented in type 'int'
      #0 do_up init=2Ec:2394:59
      #1 =
check_connection_established forward=2Ec:375:18

Bound both values by BIG_T=
IMEOUT, which common=2Eh already defines as the
upper bound for timeouts, s=
o the sum stays representable and a delay or
window beyond one week is turn=
ed down rather than quietly inverted=2E

Change-Id: I99819f9982be9a7bb35fd4=
36ce2ca26c454afb28
Signed-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
Assiste=
d-by: Claude Code:claude-opus-5-5
---
M doc/man-sections/vpn-network-option=
s=2Erst
M src/openvpn/options=2Ec
2 files changed, 11 insertions(+), 3 dele=
tions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/76/2476/1

diff --git a/doc/man-sections/vpn-network-options=2Erst b/do=
c/man-sections/vpn-network-options=2Erst
index f282982=2E=2Ea7789fa 100644
=
--- a/doc/man-sections/vpn-network-options=2Erst
+++ b/doc/man-sections/vpn=
-network-options=2Erst
@@ -474,6 +474,9 @@
   ``w`` seconds (default :code:=
`30`) for the TAP-Win32 adapter
   to come up before adding routes=2E
 
+  =
``n`` and ``w`` must each be between :code:`0` and :code:`604800`
+  (one w=
eek)=2E
+
 --route-ipv6 args
   Setup IPv6 routing in the system to send th=
e specified IPv6 network into
   OpenVPN's *tun*=2E
diff --git a/src/openvp=
n/options=2Ec b/src/openvpn/options=2Ec
index 0bba803=2E=2Ec10bc41 100644
-=
-- a/src/openvpn/options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -5380,10 +538=
0,15 @@
         options->route_delay_defined =3D true;
         if (p[1])
=
         {
-            options->route_delay =3D positive_atoi(p[1], msglev=
el);
-            if (p[2])
+            if (!atoi_constrained(p[1], &optio=
ns->route_delay, p[0], 0, BIG_TIMEOUT, msglevel))
             {
-         =
       options->route_delay_window =3D positive_atoi(p[2], msglevel);
+    =
            goto err;
+            }
+            if (p[2]
+               =
 && !atoi_constrained(p[2], &options->route_delay_window, "route-delay wind=
ow", 0,
+                                     BIG_TIMEOUT, msglevel))
+    =
        {
+                goto err;
             }
         }
         els=
e

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2476?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I99819f9982be=
9a7bb35fd436ce2ca26c454afb28
Gerrit-Change-Number: 2476
Gerrit-PatchSet: 1
=
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lis=
ts=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>

--odV3uPcFF4U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2476?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">options: bound both --route-delay values<br><br>--route-delay is =
in the pull permission mask, so a server can push<br>&quot;route-delay 1 21=
47483647&quot;=2E  Both values were parsed with<br>positive_atoi(), which a=
ccepts everything up to INT_MAX, and do_up() and<br>do_update() add them as=
 interval_t, that is int:<br><br>  event_timeout_init(&amp;c-&gt;c2=2Eroute=
_wakeup_expire,<br>                     c-&gt;options=2Eroute_delay + c-&gt=
;options=2Eroute_delay_window,<br>                     now);<br><br>The sum=
 overflows, and event_timeout_init() clamps the wrapped negative<br>value t=
o 0, so the longest window that can be asked for becomes no<br>window at al=
l: the next check_add_routes() finds route_wakeup_expire<br>already trigger=
ed and installs the routes with ISC_ERRORS instead of<br>waiting for the in=
terface to come up=2E<br><br>Reproduced with a UBSan build (clang -fsanitiz=
e=3Dundefined,integer,<br>--enable-werror) and a loopback p2p pair, --route=
-delay 1 2147483647 on<br>one side:<br><br>  init=2Ec:2394:59: runtime erro=
r: signed integer overflow:<br>  1 + 2147483647 cannot be represented in ty=
pe &#39;int&#39;<br>      #0 do_up init=2Ec:2394:59<br>      #1 check_conne=
ction_established forward=2Ec:375:18<br><br>Bound both values by BIG_TIMEOU=
T, which common=2Eh already defines as the<br>upper bound for timeouts, so =
the sum stays representable and a delay or<br>window beyond one week is tur=
ned down rather than quietly inverted=2E<br><br>Change-Id: I99819f9982be9a7=
bb35fd436ce2ca26c454afb28<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=
=2Ecom&gt;<br>Assisted-by: Claude Code:claude-opus-5-5<br>---<br>M doc/man-=
sections/vpn-network-options=2Erst<br>M src/openvpn/options=2Ec<br>2 files =
changed, 11 insertions(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks=
" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/76/2476/1</pre><=
pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><spa=
n>diff --git a/doc/man-sections/vpn-network-options=2Erst b/doc/man-section=
s/vpn-network-options=2Erst</span><br><span>index f282982=2E=2Ea7789fa 1006=
44</span><br><span>--- a/doc/man-sections/vpn-network-options=2Erst</span><=
br><span>+++ b/doc/man-sections/vpn-network-options=2Erst</span><br><span>@=
@ -474,6 +474,9 @@</span><br><span>   ``w`` seconds (default :code:`30`) fo=
r the TAP-Win32 adapter</span><br><span>   to come up before adding routes=
=2E</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+  ``n`` and ``w`` must each be between :code:`0` and :code:`604800`</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+  (one week)=2E</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> --route-ipv=
6 args</span><br><span>   Setup IPv6 routing in the system to send the spec=
ified IPv6 network into</span><br><span>   OpenVPN&#39;s *tun*=2E</span><br=
><span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span=
><br><span>index 0bba803=2E=2Ec10bc41 100644</span><br><span>--- a/src/open=
vpn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><sp=
an>@@ -5380,10 +5380,15 @@</span><br><span>         options-&gt;route_delay=
_defined =3D true;</span><br><span>         if (p[1])</span><br><span>     =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            opti=
ons-&gt;route_delay =3D positive_atoi(p[1], msglevel);</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            if (p[2])</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            if (!atoi_constrained(p[1], =
&amp;options-&gt;route_delay, p[0], 0, BIG_TIMEOUT, msglevel))</span><br><s=
pan>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
             options-&gt;route_delay_window =3D positive_atoi(p[2], msgleve=
l);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                =
goto err;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          =
  }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (=
p[2]</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 &amp;&amp; !atoi_constrained(p[2], &amp;options-&gt;route_delay_window, &q=
uot;route-delay window&quot;, 0,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                                     BIG_TIMEOUT, msglevel))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                goto err;</=
span><br><span>             }</span><br><span>         }</span><br><span>  =
       else</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2476?usp=3Demail">change 2476</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2476?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerrit=
-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master=
 </div>
<div style=3D"display:none"> Gerrit-Change-Id: I99819f9982be9a7bb35=
fd436ce2ca26c454afb28 </div>
<div style=3D"display:none"> Gerrit-Change-Num=
ber: 2476 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<di=
v style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>

</body></html>
--odV3uPcFF4U=--


--===============8872956322363918120==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8872956322363918120==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8872956322363918120==--

