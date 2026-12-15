Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0C8606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D9kChdPv;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=c8WK2og0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NebNDAn1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Z/LYB3V6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=9X2yc8/v8/mJkd1gDtHtPY0srkAqzwRj2IupGVp9vQ0=; b=D9kChdPvEeLeSBJUMUI11Q+xIK
	t8ZoD2Vtj1smRLfzFKlKb7T+0CS+bOnLChQAv3+ZIDnPwyBh8FQqE6FcjHj1aaZ64g7yRkiCf3aGT
	c1TwRe5/rTDvMpu5TzqCj5gotKs1e1FV58TNyO9e7Drk0w9Oa0QbBVIjwVSb+fHocUpQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdXfa-000000001U1-31BD;
	Tue, 15 Dec 2026 18:54:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdXfX-000000001Tu-0BB7
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:54:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kN4WN+cMe40D2VqGMdcjbDQBPQTph+QKSMc9SCfi3HY=; b=c8WK2og0ZRlEiy/HK275gpzck8
 uIvzWmVpOo+w5YPvCuY+7GEoaEZ9sq8j4Q8GaFh+09UpVjFdD78KRDG5Xn32ZGC9TGzcBcTAHD+LO
 i2ldjGdZW0sevxcGL/dADcCUzaXDhoz3oyp7moQFyBWyXEKZ/5XptraP4jIzHUls9k7o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kN4WN+cMe40D2VqGMdcjbDQBPQTph+QKSMc9SCfi3HY=; b=NebNDAn1M7xEfLXJ6cXopViY/k
 frnPL8hY+1IYwV0XDe0hJ9z5uuWCHfpGNE91MBi7X/7gz1r80vw5DqXuQ9LVNYXi7c9vI4iFM8GW4
 ikhO0KWYBqEdyJmzjemHO7vLoIXMXKViasXxJRE5m6N2FguJDB3ilyHfcFiYRtKnNrBk=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdXfW-000000007VU-1aCf for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:54:34 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so692316f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 10:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797360868; x=1797965668; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kN4WN+cMe40D2VqGMdcjbDQBPQTph+QKSMc9SCfi3HY=;
 b=Z/LYB3V67c0nih07Q40sFVUG82yDiBoEU4g3F+HmAZ3vVKuj6Bq0Rwk5q0W73gruzD
 Iq1uiEalfW7SIbAqPrODKPW0HvFTcvibXQn8xW6uq6u3seZGu6DV509b28hy831mvDDs
 fUm2UFqUpxly61/REYA6Ekdzg/0p33p5NhVF2adyH1/N4vwZHi6oWwxpeGonYa0tJYAo
 e3b4Npqgu6CrDN/O1gSsGfrRiTWc3fHcrlrYA1hZI7ZncaqxcaHXW6EXswVSB5qa4TZg
 LdoVc2gJUhtcTGaAQivgipjOmB1oF2ROJ+d4JVc21aiy2aCmCHNfLFq/oBnp5n/HqpuG
 plMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797360868; x=1797965668;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kN4WN+cMe40D2VqGMdcjbDQBPQTph+QKSMc9SCfi3HY=;
 b=DEcGrnXzBbk5EZtzzEabtDlCEz8SE282NOdLDm+8BRgWagM6ytvM7vZ5xxOHCcGA7B
 InhMF2tx81SindwxNvtvTjHhlw25sB7x17AMABGlLpvnG+o/40w9seE0Ee8ORL+5qSMZ
 WODgiDcBcTQPqsWd/z/eYxESP5KIB/OWgKKZHf9uitfmAykpzug0Z3JcZ/L7AjPzulLT
 dZv/HsoW9jvpygLkwPrGBWsAtTeMWfBfioIffuEsmFS87fJug62YBJxG+fwaOeIFt3eR
 91SLLkW1jSu26hkRNnoam2L+iJfN0mUjURliOvGuwcKv3iVUg+MHWLkf+BJ3Spd2bEIr
 bQTA==
X-Gm-Message-State: AB4q+uHq7Nyx1wNUZdnCwLpECAOHGJPU2PdET+Vr/15LDuMSDBqoxNDa
 sn+jxbLiKdmagxwXjAwvC399r93hNETY4nXoWpzUJylVP7p/ipPXFdG/Blsbj8Pmq5Sm1T6U0KF
 bY6jyEu2/Jp0Emd6lyzlTljeyxjCLdO1vLcAQffAQ3pXCPDgHxkY9fDP2HrUUj73PHbbDU0r4V4
 y8Y9+ALw==
X-Gm-Gg: AZFdTZfg6yCvohH1Y7LyCTWt4aEQNPepZlNZFFi0Fm+WlC4UbRG+f7sXr3PUcryzK9p
 aSQmem/fTHgcmDyJ0oI/UJ1KqsrMo7dYRlB/Yj7WU4jRhTpc3s7rGyJZlxjdV0RIVFXYKpKklwt
 aoUHlw0tBuGQFFRAb5cGahV6T+acwcSDpr9+eN5pwFj2kBP58j0aFOFpQla8izbrcsHz32RaJBQ
 m0s5oOIZxeeGzFn7pxDj1HrtQ5rFrvm6Fxnlv3Gmyo2tykAfRj+574km8stPHu5X6boYha400eE
 yRIOJwuTJrjAQk//orRB+0fWPO++eogja3uPI95fA9Hl18jDnAGflydhHtE9hZEB1yM1SV9hacZ
 /rsW7dQFjs/1UtXSLQNdEHCngLP1Db9I0qXpBmd3zyJJyyogxrWK5BeUy9SWwdlp6yViPiy87+H
 9Bez6h8z/VucBlDzvRt2tDWG9phQ0ManETTDqms1jY1cC6teRfI0nw1rhdhjZoVap0COO5AGTyE
 bcvG3h9rEcL5IDhO2PPeN0eM9g/vEl5HntF4gJJOoa/deHA1CLXslAz2LcXGoWGr30jlvXFI83a
 bQxfubCQVtbG6rzG0GC+XCof3KgoohqBP+1ylLP8n+sTX/Myba7yclCai6ncANe2sU8IRtbZV+Z
 MzDCK2xRdNr7YfDto3REs8uZlAMZVaU11LZiY+oj9BZTBtfakIlsXGfch56iK7iFGV4OBQ4WN+M
 hSqJ3Xuyazy5UkN9Bc1RERq6cFJxaDgudkisbskQ==
X-Received: by 2002:a05:6000:26c9:b0:4aa:6e52:23a9 with SMTP id
 ffacd0b85a97d-4ea5b993c0bmr298886f8f.15.1797360867672; 
 Tue, 15 Dec 2026 10:54:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ad3csm333608f8f.6.2026.12.15.10.54.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:54:27 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 18:54:27 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I042dab3913a527efacd9fd8708b5773a70e9a610
X-Gerrit-Change-Number: 2434
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2434?usp=email>
X-Gerrit-Commit: b832b1bac8c11df16bea092458a3fb4f0becd4c0
References: <gerrit.1797360865000.I042dab3913a527efacd9fd8708b5773a70e9a610@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYwODY1MDAwLkkwNDJkYWIzOTEzYTUyN2VmYWNkOWZkODcwOGI1NzczYTcwZTlhNjEwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <fa0b7a8a36a1598378dfb8b727c79c0966707949-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdXfW-000000007VU-1aCf
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: keep IPv4
 --dns servers out of the IPv6 list
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============9071425720330962915=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9071425720330962915==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XEP2xcHi5rE="; charset=UTF-8

--XEP2xcHi5rE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2434?usp=3Demail

to review the following change=2E
=


Change subject: options: keep IPv4 --dns servers out of the IPv6 list
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

options: keep IP=
v4 --dns servers out of the IPv6 list

On Windows and Android, tuntap_optio=
ns_postprocess_dns() copied a --dns
server's IPv4 addresses to tt->dns only=
 while three were stored=2E The
fourth one went to tt->dns6 instead, read f=
rom the address union as an
IPv6 address: 4=2E4=2E4=2E4 became 404:404::=2E=


Check the family first and use all N_DHCP_ADDR slots of each list, as
bef=
ore=2E Addresses that don't fit are reported as overflow=2E

Broken since 2=
dfc4f82 ("dns: deal with --dhcp-options when --dns is
active")=2E

Change-I=
d: I042dab3913a527efacd9fd8708b5773a70e9a610
Signed-off-by: Razvan Cojocaru=
 <razvanc@mailbox=2Eorg>
---
M src/openvpn/options=2Ec
1 file changed, 10 i=
nsertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:294=
18/openvpn refs/changes/34/2434/1

diff --git a/src/openvpn/options=2Ec b/s=
rc/openvpn/options=2Ec
index 05583c6=2E=2Ec8fecb0 100644
--- a/src/openvpn/=
options=2Ec
+++ b/src/openvpn/options=2Ec
@@ -2828,11 +2828,18 @@
         =
bool overflow =3D false;
         for (size_t i =3D 0; i < s->addr_count; +=
+i)
         {
-            if (s->addr[i]=2Efamily =3D=3D AF_INET && tt->d=
ns_len + 1 < N_DHCP_ADDR)
+            if (s->addr[i]=2Efamily =3D=3D AF_IN=
ET)
             {
-                tt->dns[tt->dns_len++] =3D ntohl(s->add=
r[i]=2Ein=2Ea4=2Es_addr);
+                if (tt->dns_len < N_DHCP_ADDR)
+=
                {
+                    tt->dns[tt->dns_len++] =3D ntohl(s->=
addr[i]=2Ein=2Ea4=2Es_addr);
+                }
+                else
+    =
            {
+                    overflow =3D true;
+                }
  =
           }
-            else if (tt->dns6_len + 1 < N_DHCP_ADDR)
+       =
     else if (tt->dns6_len < N_DHCP_ADDR)
             {
                 t=
t->dns6[tt->dns6_len++] =3D s->addr[i]=2Ein=2Ea6;
             }

-- 
To vi=
ew, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2434?usp=3Demail
To un=
subscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I042dab3913a527efacd9fd8708=
b5773a70e9a610
Gerrit-Change-Number: 2434
Gerrit-PatchSet: 1
Gerrit-Owner: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--XEP2xcHi5rE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2434?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">options: keep IPv4 --dns servers out of the IPv6 list<b=
r><br>On Windows and Android, tuntap_options_postprocess_dns() copied a --d=
ns<br>server&#39;s IPv4 addresses to tt-&gt;dns only while three were store=
d=2E The<br>fourth one went to tt-&gt;dns6 instead, read from the address u=
nion as an<br>IPv6 address: 4=2E4=2E4=2E4 became 404:404::=2E<br><br>Check =
the family first and use all N_DHCP_ADDR slots of each list, as<br>before=
=2E Addresses that don&#39;t fit are reported as overflow=2E<br><br>Broken =
since 2dfc4f82 (&quot;dns: deal with --dhcp-options when --dns is<br>active=
&quot;)=2E<br><br>Change-Id: I042dab3913a527efacd9fd8708b5773a70e9a610<br>S=
igned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src=
/openvpn/options=2Ec<br>1 file changed, 10 insertions(+), 3 deletions(-)<br=
><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/34/2434/1</pre><pre style=3D"font-family: monospace,monospac=
e; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/src=
/openvpn/options=2Ec</span><br><span>index 05583c6=2E=2Ec8fecb0 100644</spa=
n><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/openvpn=
/options=2Ec</span><br><span>@@ -2828,11 +2828,18 @@</span><br><span>      =
   bool overflow =3D false;</span><br><span>         for (size_t i =3D 0; i=
 &lt; s-&gt;addr_count; ++i)</span><br><span>         {</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-            if (s-&gt;addr[i]=2Efamily =
=3D=3D AF_INET &amp;&amp; tt-&gt;dns_len + 1 &lt; N_DHCP_ADDR)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            if (s-&gt;addr[i]=2E=
family =3D=3D AF_INET)</span><br><span>             {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                tt-&gt;dns[tt-&gt;dns_len++=
] =3D ntohl(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+                if (tt-&gt;dns_len &lt; N_DHCP_A=
DDR)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
   tt-&gt;dns[tt-&gt;dns_len++] =3D ntohl(s-&gt;addr[i]=2Ein=2Ea4=2Es_addr)=
;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+                else=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                    o=
verflow =3D true;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              }</span><br><span>             }</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            else if (tt-&gt;dns6_len + 1 &lt; N_DH=
CP_ADDR)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
 else if (tt-&gt;dns6_len &lt; N_DHCP_ADDR)</span><br><span>             {<=
/span><br><span>                 tt-&gt;dns6[tt-&gt;dns6_len++] =3D s-&gt;a=
ddr[i]=2Ein=2Ea6;</span><br><span>             }</span><br></pre><p>To view=
, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2434?usp=3Dem=
ail">change 2434</a>=2E To unsubscribe, or for help writing mail filters, v=
isit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settin=
gs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><=
div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActio=
n"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2434?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div=
></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I042dab3913a527efacd9fd8708b5773a70e9a610 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2434 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn=
-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</b=
ody></html>
--XEP2xcHi5rE=--


--===============9071425720330962915==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9071425720330962915==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9071425720330962915==--

