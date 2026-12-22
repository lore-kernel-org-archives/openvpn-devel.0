Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4552606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aheu8k5+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QK0OxU33;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PxH2Xogp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gidDW2uV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Mm8Mac6XMEOVVJ1DuBTqRTnTFSFQMg/fm5oqZEGvM88=; b=aheu8k5+JCiOKwroKEYhtVx7ov
	XCN+VZb3x5bZa388F0nRSQTCJqkIq+qPjuQGcomkdrahftxvKevSkzfUJV4TUseVN1WybvLIBlNgr
	zwPWZEtXeJ/9603zLP9cxIzzXZZxx82aMXQpVfqC66EpW6lXaoygD1LC3eIqY/uYF6XY=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfxcw-000000006PY-2NPx;
	Tue, 22 Dec 2026 11:01:54 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfxcv-000000006PN-2oXS
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:01:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4eH/2bMSzymn2+s155O5opOwRuqKQ3Km/Ubckt27lmo=; b=QK0OxU33tlyNdX0RQWYiAfcyG9
 LUfHLS5ATDe/qdo0Ccwkp5mO7IRpbsyyVETdpZFRNr1TBUFg+9xBt/MyKTVlQHcBK9griXz0fmY7k
 QYfTzjjapIAw8xLxwHRicv6JoQRfdG01JtKRWIdk2jFzuKvh9GEYhHND0Ruij0m2zqY4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4eH/2bMSzymn2+s155O5opOwRuqKQ3Km/Ubckt27lmo=; b=PxH2XogpP+T9/weycjEvleECp2
 GIdcPOV7DR36BKURSgi1kI82ljUALx8okubBOgRPPj8wBdn4E2FXN2Es3VJ/ruJwj7ESCpI9vI26C
 BLaVQSpC9DY1NBfn/tw/WxzMA9C0FtbHvyU7Np7Ok21xwB3BDpF0rMLqLXZgJmfjrFyI=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfxcu-000000007iG-06Yo for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 11:01:53 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so5293665e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 03:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797937305; x=1798542105; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4eH/2bMSzymn2+s155O5opOwRuqKQ3Km/Ubckt27lmo=;
 b=gidDW2uVtSMUMfhh8w25PdwkSIyWAf2euMYdBCPmOc71m4Sejf/9nw4igNlxk9WTAE
 eJnPCZ3k62VzL3oCjqLavg+mjATgOidEG4/ZQ2jxNBAgjcQHcpDCSSnD5hLi3B2muoTB
 ewvMs70DMzC31i0IA2g7CGzByllrNPz3orBYT1qOWItx6Upm13cIXfh3Es6bRGWTf9Va
 fSIuX1Ka/6cmLo2iU6YJTzJYXLtXkdKmxlm/g7SbFfyLfx29FEov7VrPWyYzucXesY+0
 dEyrLnWjDIYvlx5xNSAd6l2JTH9Zg1L2VCpiOJIZxr2+DIi3n2cZbxmwVJh27IxTKj7b
 7pVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937305; x=1798542105;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4eH/2bMSzymn2+s155O5opOwRuqKQ3Km/Ubckt27lmo=;
 b=FB88Z8aLwMl5YP8f6UPOW/gixZlSRrQiRycmSdCQKEHXaXMRdyMyQ2g7nXmtYYraEI
 zwz+UlNg4K5WsRbGiINE57HjWpXOixjHbOtCwVneTwXe5CGFiHO4CPsE07ErPpXLjua+
 iKW1rSMAkDy7EkUj+G9q/xBI95m+dLu4zLky/mrQluJk4C/uNPnPOAfKblbhGk7jUGon
 vhGUStzc09rIBtc6/kQgoksEvkCblKbUDfyO/TvCuA/IHizv4ty780utvMqhbtyH2mCB
 ieDK9dRE/VT0LaXjlwunGTaoLDnAv0pDxxPb5AUhsK6njQngGFcxo2FuSOXFRCKjGRvb
 cl+w==
X-Gm-Message-State: AB4q+uEImcF+vKlB+8MVEl1kBrvkpdoW1PCijw+FQ1LzD0EM9z/6MPKJ
 2B6d3VwKtqVbEVs6Elkf2NBY1wtBs6hXKymru4tqB8FcdTG1xtoFDbSJ2a2J6cwPWZEFccCJZMm
 O28/6SVBTz1WipfXW44ksGyWyT1mqTig8PV1yCvaRUhh/AAU+9ihc7Y5Fns7W2ePwvUjqDMrEyX
 Yztxyn+w==
X-Gm-Gg: AZFdTZcGByl0taf4pJxSGySjIE2hzNw7980g0wdAN0Hqg4SzdH/x5i2eQxpH5c1rXes
 ybJUtJjV4g28B/+Jbgx56hP41fWKbVdNUkv6n7oVw3u522Y+1fGDhfr8y04UZkMd1e2hO5RYeWF
 9XitPeVCAJNQCZQlD4Us5hcRAFP+5LVC3fDFD85QR84w4aizKJchII4BMaFDWXZzw6r7hHx/iPB
 opYF5R4PjW7LAUilzBM1AbnsfdLQR8pP1Mk5QSdTykRXBSLg4+FJZKHO5kUIQVyQ5fcaJy+CjAS
 Rymh7ZDYiApXu7u5pQepj/SeVOHCzcyC2ohA/XxqrIjINb/hwsuo8fT+F7iCiO0A6rDyqPzvlRx
 ceMEME7ojZ1JuW/0mZM5h1pA2SoYltz+aZX0/niucErC2qFF6x1G+2XbhCSeLEE2zjtzPM/HYBh
 /q/ILAbdwk+Xe7pZzZRRJfi0dfuXa38yoIRCDt+JdAJqmxIGUSOHA2TowFz1hVq1hFrWzP8MPVS
 /to7smcnyu8Hk9dHKjl1HIvJ6lAylM3aB4sU2TW4HTMn7OpLQFJADudyWiWVWE4ff54h54wIJOQ
 k95AqFAdecNddkinog0Rh7EOtnxkRe/nLUNO7UFCwgNXU1g3ucWJj14rD5Mrdzi3Oq5pvTBnlBs
 ZLz/jr/+VXUyxUegclIN3E5jP4TNYq+wLIflQ7C5smNU2m3B1F6V58PAnCHupduj22EO/qz/BZD
 xi8PYbLaAWFvuqwpVa6NPwtH9w6s0Oox3tgYOVwQ==
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id
 5b1f17b1804b1-4bdcf8914demr28191795e9.11.1797937305192; 
 Tue, 22 Dec 2026 03:01:45 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19de514sm22692544f8f.35.2026.12.22.03.01.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:44 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 11:01:44 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: If5df0ec9c96b2ce55e04e3bb4c799d48e983f534
X-Gerrit-Change-Number: 2464
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2464?usp=email>
X-Gerrit-Commit: 477812ac952ac2c4331fd0eb3771d22f2ee90c9c
References: <gerrit.1797937301000.If5df0ec9c96b2ce55e04e3bb4c799d48e983f534@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3OTM3MzAxMDAwLklmNWRmMGVjOWM5NmIyY2U1NWUwNGUzYmI0Yzc5OWQ0OGU5ODNmNTM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <98f88fe8395b59056aacfd2cb1f08c7233c8c144-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfxcu-000000007iG-06Yo
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: socket: fix use
 after free with --socks-proxy over UDP and --preresolve
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8430549055254136479=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8430549055254136479==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="rR7tlZtAPi8="; charset=UTF-8

--rR7tlZtAPi8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2464?usp=3Demail

to review the following change=2E
=


Change subject: socket: fix use after free with --socks-proxy over UDP an=
d --preresolve
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=


socket: fix use after free with --socks-proxy over UDP and --preresolve

=
Once the UDP association with a socks proxy is set up, we drop the
proxy's =
address list to resolve the OpenVPN server instead=2E We freed
that list un=
conditionally, but with --preresolve it belongs to the DNS
cache, so the ne=
xt connection attempt got the freed list from the cache
again=2E Usually th=
at ends in an ASSERT in set_actual_address(), and the
client exits on its f=
irst reconnect=2E

Only free the list if it did not come from the DNS cache=
, like we do
when closing the link socket=2E

Change-Id: If5df0ec9c96b2ce55=
e04e3bb4c799d48e983f534
Signed-off-by: Steffan Karger <steffan@karger=2Eme>=

---
M src/openvpn/socket=2Ec
1 file changed, 5 insertions(+), 1 deletion(-=
)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/64/=
2464/1

diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=2Ec
index =
867ded3=2E=2Edfdbd61 100644
--- a/src/openvpn/socket=2Ec
+++ b/src/openvpn/=
socket=2Ec
@@ -1314,9 +1314,13 @@
     addr_zero_host(&sock->info=2Elsa->ac=
tual=2Edest);
     if (sock->info=2Elsa->remote_list)
     {
-        freea=
ddrinfo(sock->info=2Elsa->remote_list);
+        if (!sock->info=2Elsa->rem=
ote_list_cached)
+        {
+            freeaddrinfo(sock->info=2Elsa->rem=
ote_list);
+        }
         sock->info=2Elsa->current_remote =3D NULL;
 =
        sock->info=2Elsa->remote_list =3D NULL;
+        sock->info=2Elsa->=
remote_list_cached =3D false;
     }
 
     resolve_remote(sock, 1, sig_inf=
o);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2464?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: If5df0ec9c96b=
2ce55e04e3bb4c799d48e983f534
Gerrit-Change-Number: 2464
Gerrit-PatchSet: 1
=
Gerrit-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Sc=
hwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>

--rR7tlZtAPi8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Steffan Karger would like Arn=
e Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2464?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">socket: fix use after free with --socks-proxy over UDP and --=
preresolve<br><br>Once the UDP association with a socks proxy is set up, we=
 drop the<br>proxy&#39;s address list to resolve the OpenVPN server instead=
=2E We freed<br>that list unconditionally, but with --preresolve it belongs=
 to the DNS<br>cache, so the next connection attempt got the freed list fro=
m the cache<br>again=2E Usually that ends in an ASSERT in set_actual_addres=
s(), and the<br>client exits on its first reconnect=2E<br><br>Only free the=
 list if it did not come from the DNS cache, like we do<br>when closing the=
 link socket=2E<br><br>Change-Id: If5df0ec9c96b2ce55e04e3bb4c799d48e983f534=
<br>Signed-off-by: Steffan Karger &lt;steffan@karger=2Eme&gt;<br>---<br>M s=
rc/openvpn/socket=2Ec<br>1 file changed, 5 insertions(+), 1 deletion(-)<br>=
<br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn=
 refs/changes/64/2464/1</pre><pre style=3D"font-family: monospace,monospace=
; white-space: pre-wrap;"><span>diff --git a/src/openvpn/socket=2Ec b/src/o=
penvpn/socket=2Ec</span><br><span>index 867ded3=2E=2Edfdbd61 100644</span><=
br><span>--- a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/soc=
ket=2Ec</span><br><span>@@ -1314,9 +1314,13 @@</span><br><span>     addr_ze=
ro_host(&amp;sock-&gt;info=2Elsa-&gt;actual=2Edest);</span><br><span>     i=
f (sock-&gt;info=2Elsa-&gt;remote_list)</span><br><span>     {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        freeaddrinfo(sock-&gt;info=
=2Elsa-&gt;remote_list);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        if (!sock-&gt;info=2Elsa-&gt;remote_list_cached)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            freeaddrinfo(sock-&gt;info=2E=
lsa-&gt;remote_list);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        }</span><br><span>         sock-&gt;info=2Elsa-&gt;current_remote=
 =3D NULL;</span><br><span>         sock-&gt;info=2Elsa-&gt;remote_list =3D=
 NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        sock-=
&gt;info=2Elsa-&gt;remote_list_cached =3D false;</span><br><span>     }</sp=
an><br><span> </span><br><span>     resolve_remote(sock, 1, sig_info);</spa=
n><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2464?usp=3Demail">change 2464</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2464?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: newchange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn=
 </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div styl=
e=3D"display:none"> Gerrit-Change-Id: If5df0ec9c96b2ce55e04e3bb4c799d48e983=
f534 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2464 </div>
=
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"displa=
y:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>

</body></html>
--rR7tlZtAPi8=--


--===============8430549055254136479==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8430549055254136479==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8430549055254136479==--

