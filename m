Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CA8606A31D
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Uwnblxtv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MOgBbqjN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Xy0unqU5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eWflxtxF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=ZRQw/xMljVDuIcL+DUoyPk1t6Sl6ipTCVgb8Qy1JzBs=; b=UwnblxtvEBS7I5E6JmKs/psiqi
	NlxtOdjuj7AA+Z+gXk73R7NsNrZ3uBBUS4s4SxZquQNqHhq7+MA2n4tjkfXRB0igjsIz7uSwcxfaZ
	EsM+wnIKlUpN1aRe0n0KTm9K/U1iFov54GkfiPF6e5x/9P9kiB29mjLgGEgu2o6tNGow=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdstM-000000005v2-2snb;
	Wed, 16 Dec 2026 17:34:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdstL-000000005uu-2EYL
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 17:34:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u7KdqsRTFhQabEimgFF3I6McQUGbi8tiS+gSMbZL5Rs=; b=MOgBbqjNHNUxVxlPe5ccEft1Tk
 sHvRox20NIVUpyFkEKvlNwKOp5yX2luGJszWKd+WLzQOCW2mrnXxE1sEH+VTgsjL1hF85jnJNplXR
 woXIRl/exOwudRKcjrtdRzAHB22+uQJvHb2ouV9sXgAy/2Y9965KbXkn8PQWuOB/Efec=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u7KdqsRTFhQabEimgFF3I6McQUGbi8tiS+gSMbZL5Rs=; b=Xy0unqU5IvHMWFHYMUPPg6jHzg
 dBxnCU7O1Gb18y+Yii6jQUTxO4g0ovin9Ykglgqjh9JFxisjcZXkZeccYcXA21Yi80ZCNIOrsoX89
 Fk3/p43d5N3aMD7iwOQbInPHB0HQSlOiSuTX+kF/VyUT0OBmNtmFHDICKbAQOQ+JzSY4=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdstG-00000000648-0mXs for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 17:34:15 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso18723545e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 09:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797442443; x=1798047243; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=u7KdqsRTFhQabEimgFF3I6McQUGbi8tiS+gSMbZL5Rs=;
 b=eWflxtxFANQp/jlKUziHj8BiOTQzR4709x4hGDOE/IHU9+uLlYnDMTPH8Fv4T7AAvW
 6y9Q+BHS8TB5IpSZFpCTC+m7s2K6ITbNzOALQKMKDhsmqS/Kllrxw1rz5kfBu+ys8U1C
 1hUaK4l521HcGNd2zhjDi9T7K+YQU/reSUOCJDKGeQApJO5XIVop+dZifzO7YHZdeaC+
 mpi5Q8dub1SvX1OIRBUaHNHPXzmUzkD1iF2VHYlT7/+3eZ6T44YCeGYRF9JMmB04nrPk
 S+3lKxh2Bw/XRzEUYrxaQ+kPHY/oavyHXCr4wPCoz08sWWUYtMzYh2/2eBL9/QScUS/Z
 51hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797442443; x=1798047243;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u7KdqsRTFhQabEimgFF3I6McQUGbi8tiS+gSMbZL5Rs=;
 b=aBsP++ySfGekDj72jbrLrPb6TPEEEkd5rPM9o/VtbEoG0DQoVGo5HBTtUPWjaqBCj8
 fS8N9VLnTPJPhJi5r7ShL0qY4lYiXXbOxeosdmcbG94lOfXbArCcC/7ozbpacJVcgdO/
 tPw4f/e/kHzxT96q7FkTClv+UvWz0gTaZMTffKf+t24vnNAwTZ23QsjAbOf3dVQjplX+
 4mVC/RvjAz6cedfV8DC2EmzG1wMiM68M//rGKqcaSwc/+rplOJ+v2bGSswZND+YRlcdQ
 /O+I8fNnugchwnw0vA8IpdlWNPSRyYnAHWnNB1rtnUFo4W6JsKm56Ilpcx5E2PHmj0bv
 fJ+A==
X-Gm-Message-State: AB4q+uFtmfQomILY2HzqPxQ2/2RTZML2KnOOCwYEbmD9SP0QpMjx4IYp
 odYcVsZgMFOUodsKb5jW26Nw8p2dx4suVchgFt9UURCeAIQ6PR2gjZxGgxw/eDVcw+rIfVaPqVj
 RLx/k15KRpHi/us29aHXCh/RDvNGok4y0y/4cxl5Id/+/w7dp5FcO4krZWmiN3B1bNe2Z
X-Gm-Gg: AZFdTZfXl3WpfzfRDlGnXrQXq3vdpuP9Xdku3jsnKQTZW1AXp8jq6d0C5sZ9ZDPB9W9
 pC7cGRe8VFTYN4pV0Huwog7PeXhG04PhBJkd2TvTfqVeMW0OGLxyVx8XWrL72f4DJduBJRZYqvV
 EJzJ4taVDu7abQwqjnhZ538vCPMch6/Jt+rxzmfb0GTCCgq+c0JicPmMcIOk6AYVzWychtZivbZ
 5sXegDfROwUdQJSoV8fGpzqU0teWs85qcx/bGMK0CGghAq4/EY7PxDHujem9sR714lOkSDqyIgx
 XQzvHYYtumlKVzAjy0NB5ujLb7+UzwwjyC0FTY+OMfo6IpTv26i2D2l+L6kLNXKVi+dwpKU4waK
 XuPVapnNXorBMxQlRDdCmw9h8lpJ2wB2EruvIlbStOxwI1rSR9AVUC0+evADeUR1cgXWMEo2QlD
 Og6aCBpuqv4jwFrV5aAo2JI5d3xiCXASdFBVo35xevNSISPPoyf/rD1r/dhh2byMFFP2hgOcvKr
 7tpP19Mtt4OBlCaJGrTLNBT26btmvvrRORZiCFitI9hlVrqIYoiqflz09RZiKZ+m+/4cA5zB3lW
 B4UbHsucYSAvPok7ZufvtgJBu0bQlk9w0Azdz1Wf0oLEQiDJzg2W/bob3mi2Wn16IjN0BiLKpbH
 J/jh4We9whQiI0jhWozrUYVeFWEEGvpL2G38xSJFw46aYxrWGsO+6siEP/sgL/RoB38LxmF5RFf
 HroYJLsQimytQPLhwZ/OAjekHpf4cO2U6HfcnGUw==
X-Received: by 2002:a05:600c:64c8:b0:4bb:5f95:c014 with SMTP id
 5b1f17b1804b1-4bd92d241d8mr59766175e9.19.1797442441918; 
 Wed, 16 Dec 2026 09:34:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9348a0basm51715535e9.2.2026.12.16.09.34.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:34:01 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 17:34:01 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Iae8ccf312b6817cc883f7d2f99838679a610058e
X-Gerrit-Change-Number: 2443
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2443?usp=email>
X-Gerrit-Commit: 82b40fb7067deb8681b54478d05cad646d6a6c2c
References: <gerrit.1797442439000.Iae8ccf312b6817cc883f7d2f99838679a610058e@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NDQyNDM5MDAwLklhZThjY2YzMTJiNjgxN2NjODgzZjdkMmY5OTgzODY3OWE2MTAwNThlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5cca03455bb364f428740c64d219258aed14583c-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdstG-00000000648-0mXs
Subject: [Openvpn-devel] [L] Change in openvpn[master]: proxy: use the
 strongest auth scheme the proxy offers
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7511451060720581784=="
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7511451060720581784==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="SKDY/uzlbFY="; charset=UTF-8

--SKDY/uzlbFY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2443?usp=3Demail

to review the following change=2E
=


Change subject: proxy: use the strongest auth scheme the proxy offers
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

proxy: use the s=
trongest auth scheme the proxy offers

With "auto" and "auto-nct", get_prox=
y_authenticate() takes the first
header line that starts with exactly "Prox=
y-Authenticate: Basic " or
"Proxy-Authenticate: Digest "=2E A proxy that of=
fers Basic first and
Digest second gets the password in clear text (base64)=
, although
Digest was on offer, and "auto-nct" gives up on such a proxy ins=
tead of
using Digest=2E RFC 7616 section 5=2E6 says a client MUST use the s=
trongest
scheme it understands, and section 5=2E8 describes the matching at=
tack:
a man in the middle adds a weak scheme to the choices=2E Proxies do l=
ist
Basic first: RFC 9110 section 11=2E3 suggests it as a workaround for
cl=
ients that cannot parse unknown schemes, and Squid offers its
schemes in th=
e order of its auth_param lines=2E Chromium already prefers
Digest: it pick=
s the challenge with the highest score (Digest 2,
Basic 1), and so does cur=
l with --proxy-anyauth=2E

The field name and the scheme are also compared =
case-sensitively, so
a Digest challenge in a "proxy-authenticate:" field is=
 ignored, and a
field with several challenges (RFC 9110 section 11=2E6=2E1)=
, such as
'Basic realm=3D"x", Digest realm=3D"x", nonce=3D"n"', is read as =
one Basic
challenge=2E

Look at all Proxy-Authenticate fields instead=2E Co=
mpare the field name
and the scheme case-insensitively, and split each fiel=
d into its
challenges: a list element that starts with a token not followed=
 by
"=3D" starts the next challenge, and commas inside a quoted-string do
n=
ot split=2E Keep the best challenge, the first of equally good ones, in
thi=
s order:

 1=2E a Digest challenge we can answer: it has realm and nonce, i=
ts
    algorithm is MD5 or absent, its qop includes "auth" (we always
    s=
end qop=3Dauth, and RFC 7616 section 3=2E4 allows that only if it was
    o=
ffered), and get_key_value() reads it as sent: no spaces around
    "=3D", =
and no quoted-pair, quote or trailing space in realm and
    nonce (get_key=
_value() mangles such values),
 2=2E Basic,
 3=2E any other Digest challeng=
e, or one from a line that did not fit
    the buffer (recv_line() silently=
 keeps only the start)=2E

So a Digest challenge we cannot answer never rep=
laces Basic, and a
proxy that offers nothing else still gets it, as before=
=2E MD5-sess is
in group 3: httpdigest=2Ec hashes the binary H(A1) where RF=
C 7616
section 3=2E4=2E2 uses its hex form, and the response does not carry=

algorithm=3D=2E If the crypto library has no MD5, Digest challenges are
ig=
nored (and logged), as computing the response would end OpenVPN
with a fata=
l error=2E

get_pa_var() now compares parameter names case-insensitively (R=
FC 9110
section 11=2E2), which also lets establish_http_proxy_passthru() se=
e
"Realm=3D", "Algorithm=3D" or "Opaque=3D"=2E The line buffer in
get_proxy=
_authenticate() and the value buffer in get_pa_var() grow
from 256 to 1024 =
bytes, and the Digest Proxy-Authorization line is
built in a buffer sized f=
or its values instead of in the 512 byte line
buffer, so that a challenge w=
e select is answered in full=2E Each
Proxy-Authenticate line is now logged =
as "PROXY AUTH: =2E=2E=2E" instead of
"PROXY AUTH BASIC/DIGEST: =2E=2E=2E" =
for the first one=2E

If a proxy offers Digest but accepts the user's crede=
ntials only with
Basic, OpenVPN now keeps retrying Digest, as it does after=
 a wrong
password, and the user has to select Basic explicitly=2E That is n=
ot
possible for a proxy set with --http-proxy-override or through the
manag=
ement interface=2E Changes=2Emd says so; the manual says how to
select Basi=
c=2E

Add test_proxy with unit tests for the selection and, except on
Windo=
ws, for get_proxy_authenticate() reading the headers from a
socket=2E

Test=
ed with Squid 6=2E12 offering Basic first and Digest second: before
the cha=
nge "auto" sent Basic credentials and "auto-nct" failed, after
it both auth=
enticate with Digest, also when the tunnel drops and
OpenVPN reconnects=2E =
A Basic-only proxy still works with "auto" and is
still refused with "auto-=
nct"=2E

Assisted-by: Claude Code:claude-opus-5-5
Change-Id: Iae8ccf312b681=
7cc883f7d2f99838679a610058e
Signed-off-by: Aravind O R <aravindor@gmail=2Ec=
om>
---
M CMakeLists=2Etxt
M Changes=2Emd
M doc/man-sections/proxy-options=
=2Erst
M src/openvpn/proxy=2Ec
M tests/unit_tests/openvpn/Makefile=2Eam
A t=
ests/unit_tests/openvpn/test_proxy=2Ec
6 files changed, 807 insertions(+), =
49 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn re=
fs/changes/43/2443/1

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
inde=
x b655d9a=2E=2E67dc75d 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt=

@@ -711,6 +711,7 @@
         "test_packet_id"
         "test_pkt"
        =
 "test_provider"
+        "test_proxy"
         "test_socket"
         "tes=
t_ssl"
         "test_user_pass"
@@ -948,6 +949,11 @@
         src/openvpn/=
base64=2Ec
         )
 
+    target_sources(test_proxy PRIVATE
+        tes=
ts/unit_tests/openvpn/mock_get_random=2Ec
+        src/openvpn/base64=2Ec
+=
        )
+
     target_link_libraries(test_socket PUBLIC ${RESOLV_LIBRARIE=
S})
     target_sources(test_socket PRIVATE
         tests/unit_tests/openv=
pn/mock_get_random=2Ec
diff --git a/Changes=2Emd b/Changes=2Emd
index a2f2a=
69=2E=2E8734af69 100644
--- a/Changes=2Emd
+++ b/Changes=2Emd
@@ -57,6 +57,=
24 @@
   command sources `dns_vars_file`, you can remove that, the variable=
 is no
   longer set=2E
 
+* **HTTP proxy authentication uses the strongest=
 method the proxy offers**
+
+  With `--http-proxy =2E=2E=2E auto` or `auto=
-nct`, OpenVPN used the first
+  authentication method in the proxy's reply=
=2E A proxy that offered Basic
+  before Digest got the password in clear t=
ext, and `auto-nct` failed with
+  it=2E OpenVPN now uses a Digest challeng=
e it can answer (MD5, qop "auth")
+  whenever the proxy offers one, as Chro=
mium does, and Basic otherwise=2E
+  It also reads lower case header names =
and several challenges in one
+  `Proxy-Authenticate` header, and skips Dig=
est challenges it cannot
+  answer, such as SHA-256, in favour of one it ca=
n=2E
+
+  If a proxy offers Digest but rejects OpenVPN's Digest response fo=
r your
+  account while it would accept Basic, OpenVPN keeps retrying Diges=
t, as it
+  does after a wrong password=2E Configure Basic explicitly then,=
 with an
+  `authfile`, `stdin`, or `""` and `<http-proxy-user-pass>`, inst=
ead of
+  `auto`=2E This is not possible for a proxy set with `--http-proxy=
-override`
+  or through the management interface (`proxy HTTP`)=2E
+
 ## M=
aintainer-visible changes
 
 - The configure-time option `--enable-debug` i=
s no longer  available
diff --git a/doc/man-sections/proxy-options=2Erst b/=
doc/man-sections/proxy-options=2Erst
index 7123838=2E=2Ef80d1e1 100644
--- =
a/doc/man-sections/proxy-options=2Erst
+++ b/doc/man-sections/proxy-options=
=2Erst
@@ -22,6 +22,11 @@
   automatically determine the authentication met=
hod, but to reject weak
   authentication protocols such as HTTP Basic Auth=
entication=2E
 
+  If the proxy offers both Basic and Digest, OpenVPN uses =
a Digest
+  challenge it can answer (MD5, qop "auth") rather than Basic=2E =
To use
+  Basic with such a proxy, give an ``authfile`` or :code:`stdin` in=
stead
+  of :code:`auto`=2E
+
   Examples:
   ::
 
diff --git a/src/openvpn=
/proxy=2Ec b/src/openvpn/proxy=2Ec
index 437733e=2E=2E2653c15 100644
--- a/=
src/openvpn/proxy=2Ec
+++ b/src/openvpn/proxy=2Ec
@@ -40,6 +40,9 @@
 
 #def=
ine UP_TYPE_PROXY "HTTP Proxy"
 
+/* longest Proxy-Authenticate line and Di=
gest parameter value we read */
+#define HTTP_AUTH_LINE_LEN 1024
+
 struct =
http_proxy_options *
 init_http_proxy_options_once(struct http_proxy_option=
s **hpo, struct gc_arena *gc)
 {
@@ -317,47 +320,6 @@
 }
 #endif
 
-/*
- * =
Extract the Proxy-Authenticate header from the stream=2E
- * Consumes all h=
eaders=2E
- */
-static int
-get_proxy_authenticate(socket_descriptor_t sd, =
int timeout, char **data,
-                       volatile int *signal_rece=
ived)
-{
-    char buf[256];
-    int ret =3D HTTP_AUTH_NONE;
-    while (t=
rue)
-    {
-        if (!recv_line(sd, buf, sizeof(buf), timeout, true, NU=
LL, signal_received))
-        {
-            free(*data);
-            *da=
ta =3D NULL;
-            return HTTP_AUTH_NONE;
-        }
-        chomp(=
buf);
-        if (!strlen(buf))
-        {
-            return ret;
-     =
   }
-        if (ret =3D=3D HTTP_AUTH_NONE && !strncmp(buf, "Proxy-Authent=
icate: ", 20))
-        {
-            if (!strncmp(buf + 20, "Basic ", 6))=

-            {
-                msg(D_PROXY, "PROXY AUTH BASIC: '%s'", buf=
);
-                *data =3D string_alloc(buf + 26, NULL);
-              =
  ret =3D HTTP_AUTH_BASIC;
-            }
-            else if (!strncmp(bu=
f + 20, "Digest ", 7))
-            {
-                msg(D_PROXY, "PROXY =
AUTH DIGEST: '%s'", buf);
-                *data =3D string_alloc(buf + 27,=
 NULL);
-                ret =3D HTTP_AUTH_DIGEST;
-            }
-        =
}
-    }
-}
-
 static void
 store_proxy_authenticate(struct http_proxy_info=
 *p, char *data)
 {
@@ -452,7 +414,7 @@
 get_pa_var(const char *key, const =
char *pa, struct gc_arena *gc)
 {
     char k[64];
-    char v[256];
+    c=
har v[HTTP_AUTH_LINE_LEN];
     const char *content =3D pa;
 
     while (t=
rue)
@@ -460,7 +422,8 @@
         const int status =3D get_key_value(conten=
t, k, v, sizeof(k), sizeof(v), &content);
         if (status)
         {
-=
            if (!strcmp(key, k))
+            /* parameter names are case-i=
nsensitive (RFC 9110 section 11=2E2) */
+            if (!strcasecmp(key, k=
))
             {
                 return string_alloc(v, gc);
            =
 }
@@ -475,13 +438,304 @@
         {
             ++content;
         }
-  =
      while (*content && isspace(*content))
+        while (*content && iss=
pace((unsigned char)*content))
         {
             ++content;
         =
}
     }
 }
 
+/*
+ * Length of the token (RFC 9110 section 5=2E6=2E2) at t=
he start of str=2E
+ */
+static size_t
+http_token_len(const char *str)
+{
=
+    size_t len =3D 0;
+    while (str[len] !=3D '\0'
+           && (isaln=
um((unsigned char)str[len]) || strchr("!#$%&'*+-=2E^_`|~", str[len])))
+   =
 {
+        len++;
+    }
+    return len;
+}
+
+/*
+ * Length of the list =
element (RFC 9110 section 5=2E6=2E1) at the start of str:
+ * everything up=
 to the next comma that is not inside a quoted-string=2E
+ */
+static size_=
t
+http_list_element_len(const char *str)
+{
+    bool quoted =3D false;
+ =
   size_t len =3D 0;
+    for (; str[len] !=3D '\0'; len++)
+    {
+       =
 if (quoted && str[len] =3D=3D '\\' && str[len + 1] !=3D '\0')
+        {
+=
            len++; /* quoted-pair */
+        }
+        else if (str[len] =
=3D=3D '"')
+        {
+            quoted =3D !quoted;
+        }
+       =
 else if (str[len] =3D=3D ',' && !quoted)
+        {
+            break;
+ =
       }
+    }
+    return len;
+}
+
+/*
+ * Whether the comma or space se=
parated list str contains item, compared
+ * case-insensitively, as in qop=
=3D"auth,auth-int"=2E
+ */
+static bool
+http_list_has(const char *str, con=
st char *item)
+{
+    const size_t item_len =3D strlen(item);
+    while (=
*str)
+    {
+        str +=3D strspn(str, " \t,");
+        const size_t l=
en =3D strcspn(str, " \t,");
+        if (len =3D=3D item_len && !strncasec=
mp(str, item, len))
+        {
+            return true;
+        }
+      =
  str +=3D len;
+    }
+    return false;
+}
+
+/*
+ * Whether value is wor=
d, compared case-insensitively, ignoring the spaces
+ * that get_key_value(=
) keeps after an unquoted value=2E
+ */
+static bool
+http_value_is(const c=
har *value, const char *word)
+{
+    const size_t len =3D strlen(word);
+ =
   /* strncasecmp() stops at the end of a shorter value */
+    return !str=
ncasecmp(value, word, len) && value[len + strspn(value + len, " \t")] =3D=
=3D '\0';
+}
+
+/*
+ * Whether a value from get_key_value() can go into the=
 Digest hash as is:
+ * get_key_value() keeps the backslash of a quoted-pai=
r, and the spaces
+ * before the comma after an unquoted value=2E
+ */
+sta=
tic bool
+digest_value_ok(const char *value)
+{
+    const size_t len =3D s=
trlen(value);
+    return !strpbrk(value, "\\\"") && (len =3D=3D 0 || (valu=
e[len - 1] !=3D ' ' && value[len - 1] !=3D '\t'));
+}
+
+/*
+ * Whether the=
 auth-param at p has spaces around its "=3D", which RFC 9110
+ * section 11=
=2E2 allows but get_key_value() does not=2E
+ */
+static bool
+http_param_h=
as_bws(const char *p)
+{
+    const size_t tlen =3D http_token_len(p);
+   =
 const char *eq =3D p + tlen + strspn(p + tlen, " \t");
+    return *eq =3D=
=3D '=3D' && (eq !=3D p + tlen || eq[1] =3D=3D ' ' || eq[1] =3D=3D '\t');
+=
}
+
+/*
+ * Whether establish_http_proxy_passthru() can answer this Digest =
challenge=2E
+ * It needs realm and nonce, computes MD5 digests and sends q=
op=3Dauth, which
+ * RFC 7616 section 3=2E4 allows only if the challenge of=
fers it=2E
+ */
+static bool
+digest_challenge_usable(const char *params)
+=
{
+    struct gc_arena gc =3D gc_new();
+    const char *realm =3D get_pa_v=
ar("realm", params, &gc);
+    const char *nonce =3D get_pa_var("nonce", pa=
rams, &gc);
+    const char *algor =3D get_pa_var("algorithm", params, &gc)=
;
+    const char *qop =3D get_pa_var("qop", params, &gc);
+    const bool =
usable =3D realm && digest_value_ok(realm) && nonce && digest_value_ok(nonc=
e)
+                        && (!algor || http_value_is(algor, "MD5")) && q=
op
+                        && http_list_has(qop, "auth");
+    gc_free(&gc=
);
+    return usable;
+}
+
+/* the challenge get_proxy_authenticate() has =
chosen so far */
+struct proxy_auth_choice
+{
+    int method; /* HTTP_AUTH=
_* */
+    int rank;   /* see proxy_auth_consider() */
+    char *data; /* =
the auth-params of the challenge, malloc'ed */
+};
+
+/*
+ * Keep the chall=
enge in choice if it is better than the one there=2E  A proxy
+ * can offer=
 several schemes, and RFC 7616 section 5=2E6 says the client MUST
+ * use t=
he strongest one it understands, so that the password is not sent in
+ * cl=
ear text with Basic when Digest is on offer=2E  The order is: a Digest
+ * =
challenge we can answer, Basic, then a Digest challenge we cannot answer
+ =
* or that recv_line() cut off, which is only used if nothing else is on
+ *=
 offer, as before=2E  Of equally good challenges the first one is kept=2E
+=
 * Without MD5 in the crypto library Digest challenges are ignored, as
+ * =
computing the response would end OpenVPN with a fatal error=2E
+ */
+static=
 void
+proxy_auth_consider(struct proxy_auth_choice *choice, const char *sc=
heme, size_t scheme_len,
+                    const char *params, size_t pa=
rams_len, bool truncated, bool bws)
+{
+    int method;
+    if (scheme_len=
 =3D=3D 5 && !strncasecmp(scheme, "Basic", 5))
+    {
+        method =3D H=
TTP_AUTH_BASIC;
+    }
+    else if (scheme_len =3D=3D 6 && !strncasecmp(sc=
heme, "Digest", 6))
+    {
+        if (!md_valid("MD5"))
+        {
+     =
       /* md_valid() may leave an error in the crypto library's queue */
+ =
           crypto_clear_error();
+            msg(D_PROXY, "HTTP proxy: ign=
oring Digest challenge, MD5 is not available");
+            return;
+     =
   }
+        method =3D HTTP_AUTH_DIGEST;
+    }
+    else
+    {
+       =
 return;
+    }
+
+    while (params_len > 0 && (params[params_len - 1] =3D=
=3D ' ' || params[params_len - 1] =3D=3D '\t'))
+    {
+        params_len-=
-;
+    }
+    char *data =3D malloc(params_len + 1);
+    check_malloc_ret=
urn(data);
+    memcpy(data, params, params_len);
+    data[params_len] =3D=
 '\0';
+
+    int rank =3D 2;
+    if (method =3D=3D HTTP_AUTH_DIGEST)
+   =
 {
+        rank =3D 3;
+        if (truncated || bws || !digest_challenge_=
usable(data))
+        {
+            msg(D_PROXY, "HTTP proxy: cannot answ=
er Digest challenge '%s'%s", data,
+                truncated ? " (line too=
 long)" : "");
+            rank =3D 1;
+        }
+    }
+
+    if (rank <=
=3D choice->rank)
+    {
+        free(data);
+        return;
+    }
+    =
free(choice->data);
+    choice->data =3D data;
+    choice->method =3D met=
hod;
+    choice->rank =3D rank;
+}
+
+/*
+ * Look at one header line from =
the proxy=2E  If it is a Proxy-Authenticate
+ * field (RFC 9110 section 11=
=2E7=2E1; field names are case-insensitive, section
+ * 5=2E1), go through =
its challenges=2E  A field can carry several comma separated
+ * challenges=
, each "auth-scheme [ 1*SP ( token68 / #auth-param ) ]"
+ * (section 11=2E3=
): a list element that starts with a token not followed by
+ * "=3D" starts=
 the next challenge, other elements belong to the current one=2E
+ */
+stat=
ic void
+proxy_auth_parse_field(struct proxy_auth_choice *choice, const cha=
r *line, bool truncated)
+{
+    static const char name[] =3D "Proxy-Authen=
ticate:";
+    if (strncasecmp(line, name, sizeof(name) - 1) !=3D 0)
+    {=

+        return;
+    }
+    msg(D_PROXY, "PROXY AUTH: '%s'", line);
+
+  =
  const char *value =3D line + sizeof(name) - 1;
+    const char *scheme =
=3D NULL;
+    size_t scheme_len =3D 0;
+    const char *params =3D NULL;
+=
    const char *params_end =3D NULL;
+    bool bws =3D false;
+
+    while =
(true)
+    {
+        value +=3D strspn(value, " \t");
+        const size=
_t len =3D http_list_element_len(value);
+        const size_t tlen =3D htt=
p_token_len(value);
+        const char *rest =3D value + tlen + strspn(val=
ue + tlen, " \t");
+
+        if (*value =3D=3D '\0' || (tlen > 0 && *rest =
!=3D '=3D'))
+        {
+            if (scheme)
+            {
+          =
      proxy_auth_consider(choice, scheme, scheme_len, params,
+            =
                        (size_t)(params_end - params), truncated, bws);
+  =
          }
+            if (*value =3D=3D '\0')
+            {
+          =
      return;
+            }
+            /* the scheme must be followed by=
 a space (or end the challenge) */
+            const char next =3D value[t=
len];
+            scheme =3D value;
+            scheme_len =3D (next =3D=
=3D ' ' || next =3D=3D '\t' || next =3D=3D ',' || next =3D=3D '\0') ? tlen =
: 0;
+            params =3D rest;
+            params_end =3D value + len;=

+            bws =3D http_param_has_bws(rest);
+        }
+        else if=
 (len > 0)
+        {
+            /* an auth-param of the current challeng=
e */
+            params_end =3D value + len;
+            bws =3D bws || h=
ttp_param_has_bws(value);
+        }
+
+        value +=3D len;
+        if=
 (*value =3D=3D ',')
+        {
+            value++;
+        }
+    }
+}
=
+
+/*
+ * Extract the best supported challenge from the Proxy-Authenticate =
headers
+ * in the stream=2E  Consumes all headers=2E
+ */
+static int
+get=
_proxy_authenticate(socket_descriptor_t sd, int timeout, char **data,
+    =
                   volatile int *signal_received)
+{
+    char buf[HTTP_AUT=
H_LINE_LEN];
+    struct proxy_auth_choice choice =3D { =2Emethod =3D HTTP_=
AUTH_NONE };
+    while (true)
+    {
+        if (!recv_line(sd, buf, size=
of(buf), timeout, true, NULL, signal_received))
+        {
+            fre=
e(choice=2Edata);
+            return HTTP_AUTH_NONE;
+        }
+        /=
* recv_line() keeps only the start of a line that does not fit */
+        =
const size_t len =3D strlen(buf);
+        const bool truncated =3D len =3D=
=3D sizeof(buf) - 1 && buf[len - 1] !=3D '\n';
+        chomp(buf);
+      =
  if (!strlen(buf))
+        {
+            *data =3D choice=2Edata;
+     =
       return choice=2Emethod;
+        }
+        proxy_auth_parse_field(&=
choice, buf, truncated);
+    }
+}
+
 struct http_proxy_info *
 http_proxy_=
new(const struct http_proxy_options *o)
 {
@@ -776,17 +1030,23 @@
         =
        goto error;
             }
 
-            /* send digest response *=
/
-            if (!checked_snprintf(
-                    buf, sizeof(buf)=
,
+            /* send digest response, sized for the parameters get_pa_var=
() returns */
+            struct buffer auth =3D alloc_buf_gc(strlen(usern=
ame) + strlen(realm) + strlen(nonce)
+                                     =
             + strlen(uri) + strlen((const char *)cnonce)
+                =
                                  + strlen(opaque_kv) + 256,
+             =
                                 &gc);
+            if (!buf_printf(
+     =
               &auth,
                     "Proxy-Authorization: Digest use=
rname=3D\"%s\", realm=3D\"%s\", nonce=3D\"%s\", uri=3D\"%s\", qop=3D%s, nc=
=3D%s, cnonce=3D\"%s\", response=3D\"%s\"%s",
                     username=
, realm, nonce, uri, qop, nonce_count, cnonce, response, opaque_kv))
      =
       {
                 goto error;
             }
 
-            msg(D_P=
ROXY, "Send to HTTP proxy: '%s'", buf);
-            if (!send_line_crlf(sd=
, buf))
+            msg(D_PROXY, "Send to HTTP proxy: '%s'", BSTR(&auth));=

+            const bool sent =3D send_line_crlf(sd, BSTR(&auth));
+       =
     buf_clear(&auth);
+            if (!sent)
             {
             =
    goto error;
             }
diff --git a/tests/unit_tests/openvpn/Makefi=
le=2Eam b/tests/unit_tests/openvpn/Makefile=2Eam
index de498d2=2E=2E836d456=
 100644
--- a/tests/unit_tests/openvpn/Makefile=2Eam
+++ b/tests/unit_tests=
/openvpn/Makefile=2Eam
@@ -18,6 +18,7 @@
 	packet_id_testdriver \
 	pkt_tes=
tdriver \
 	provider_testdriver \
+	proxy_testdriver \
 	push_update_msg_te=
stdriver \
 	socket_testdriver \
 	ssl_testdriver \
@@ -442,6 +443,19 @@
 	=
$(top_srcdir)/src/openvpn/list=2Ec \
 	$(top_srcdir)/src/openvpn/ssl_util=
=2Ec
 
+proxy_testdriver_CFLAGS  =3D \
+	-I$(top_srcdir)/include -I$(top_sr=
cdir)/src/compat -I$(top_srcdir)/src/openvpn \
+	@TEST_CFLAGS@ $(OPTIONAL_C=
RYPTO_CFLAGS)
+proxy_testdriver_LDFLAGS =3D @TEST_LDFLAGS@ $(SOCKETS_LIBS)
=
+proxy_testdriver_SOURCES =3D test_proxy=2Ec \
+	mock_msg=2Ec test_common=
=2Eh \
+	mock_get_random=2Ec \
+	$(top_srcdir)/src/compat/compat-strlcpy=2E=
c \
+	$(top_srcdir)/src/openvpn/base64=2Ec \
+	$(top_srcdir)/src/openvpn/bu=
ffer=2Ec \
+	$(top_srcdir)/src/openvpn/platform=2Ec \
+	$(top_srcdir)/src/o=
penvpn/win32-util=2Ec
+
 socket_testdriver_CFLAGS  =3D \
 	-I$(top_srcdir)/=
include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/openvpn \
 	-DSOURCE=
DIR=3D\"$(top_srcdir)\" @TEST_CFLAGS@
diff --git a/tests/unit_tests/openvpn=
/test_proxy=2Ec b/tests/unit_tests/openvpn/test_proxy=2Ec
new file mode 100=
644
index 0000000=2E=2E72ae603
--- /dev/null
+++ b/tests/unit_tests/openvpn=
/test_proxy=2Ec
@@ -0,0 +1,455 @@
+/*
+ *  OpenVPN -- An application to sec=
urely tunnel IP networks
+ *             over a single UDP port, with suppo=
rt for SSL/TLS-based
+ *             session authentication and key exchang=
e,
+ *             packet encryption, packet authentication, and
+ *       =
      packet compression=2E
+ *
+ *  Copyright (C) 2026 Aravind O R <aravin=
dor@gmail=2Ecom>
+ *
+ *  This program is free software; you can redistribu=
te it and/or modify
+ *  it under the terms of the GNU General Public Licen=
se version 2
+ *  as published by the Free Software Foundation=2E
+ *
+ *  =
This program is distributed in the hope that it will be useful,
+ *  but WI=
THOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILI=
TY or FITNESS FOR A PARTICULAR PURPOSE=2E  See the
+ *  GNU General Public =
License for more details=2E
+ *
+ *  You should have received a copy of the=
 GNU General Public License along
+ *  with this program; if not, see <http=
s://www=2Egnu=2Eorg/licenses/>=2E
+ */
+
+#ifdef HAVE_CONFIG_H
+#include "c=
onfig=2Eh"
+#endif
+
+#include "syshead=2Eh"
+
+#include <stdio=2Eh>
+#incl=
ude <stdlib=2Eh>
+#include <stdarg=2Eh>
+#include <string=2Eh>
+#include <s=
etjmp=2Eh>
+#include <cmocka=2Eh>
+
+#include "proxy=2Ec"
+#include "test_c=
ommon=2Eh"
+
+/* stubs for functions proxy=2Ec calls that these tests do no=
t reach */
+struct signal_info siginfo_static; /* GLOBAL */
+
+#ifdef _WIN3=
2
+struct win32_signal win32_signal; /* GLOBAL */
+
+int
+win32_signal_get(=
struct win32_signal *ws)
+{
+    assert_true(0);
+    return 0;
+}
+#endif
=
+
+void
+register_signal(struct signal_info *si, int sig, const char *text)=

+{
+    assert_true(0);
+}
+
+int
+get_server_poll_remaining_time(const st=
ruct event_timeout *server_poll_timeout)
+{
+    assert_true(0);
+    retur=
n 0;
+}
+
+bool
+get_user_pass_cr(struct user_pass *up, const char *auth_fi=
le, const char *prefix,
+                 const unsigned int flags, const c=
har *auth_challenge)
+{
+    assert_true(0);
+    return false;
+}
+
+void
=
+purge_user_pass(struct user_pass *up, const bool force)
+{
+    assert_tru=
e(0);
+}
+
+void
+protect_user_pass(struct user_pass *up)
+{
+    assert_tr=
ue(0);
+}
+
+void
+unprotect_user_pass(struct user_pass *up)
+{
+    assert=
_true(0);
+}
+
+static bool md5_available =3D true;
+
+void
+crypto_clear_e=
rror(void)
+{
+}
+
+bool
+md_valid(const char *digest)
+{
+    assert_strin=
g_equal(digest, "MD5");
+    return md5_available;
+}
+
+void
+DigestCalcHA=
1(const char *pszAlg, const char *pszUserName, const char *pszRealm,
+     =
         const char *pszPassword, const char *pszNonce, const char *pszCNon=
ce,
+              HASHHEX SessionKey)
+{
+    assert_true(0);
+}
+
+void
+=
DigestCalcResponse(const HASHHEX HA1, const char *pszNonce, const char *psz=
NonceCount,
+                   const char *pszCNonce, const char *pszQop, =
const char *pszMethod,
+                   const char *pszDigestUri, const =
HASHHEX HEntity, HASHHEX Response)
+{
+    assert_true(0);
+}
+
+/*
+ * Fee=
d the header lines (NULL terminated) to proxy_auth_parse_field() the
+ * wa=
y get_proxy_authenticate() does and check the method and challenge
+ * para=
meters it keeps=2E
+ */
+static void
+check_auth_opts(const char *const *li=
nes, bool truncated, int expect_method,
+                const char *expect=
_data)
+{
+    struct proxy_auth_choice choice =3D { =2Emethod =3D HTTP_AUT=
H_NONE };
+
+    for (; *lines; lines++)
+    {
+        proxy_auth_parse_f=
ield(&choice, *lines, truncated);
+    }
+
+    assert_int_equal(choice=2Em=
ethod, expect_method);
+    if (expect_data)
+    {
+        assert_non_nul=
l(choice=2Edata);
+        assert_string_equal(choice=2Edata, expect_data);=

+    }
+    else
+    {
+        assert_null(choice=2Edata);
+    }
+    f=
ree(choice=2Edata);
+}
+
+static void
+check_auth(const char *const *lines,=
 int expect_method, const char *expect_data)
+{
+    check_auth_opts(lines,=
 false, expect_method, expect_data);
+}
+
+#define DIGEST_PARAMS "realm=3D\=
"r\", nonce=3D\"n\", qop=3D\"auth\""
+#define BASIC_FIELD   "Proxy-Authenti=
cate: Basic realm=3D\"r\""
+#define PA_DIGEST     "Proxy-Authenticate: Dige=
st "
+
+static void
+test_proxy_auth_single(void **state)
+{
+    const cha=
r *basic[] =3D { BASIC_FIELD, NULL };
+    check_auth(basic, HTTP_AUTH_BASI=
C, "realm=3D\"r\"");
+
+    const char *digest[] =3D { PA_DIGEST DIGEST_PAR=
AMS, NULL };
+    check_auth(digest, HTTP_AUTH_DIGEST, DIGEST_PARAMS);
+
+ =
   const char *other[] =3D { "Via: 1=2E1 proxy", "Proxy-Authenticate: Negot=
iate",
+                            "Proxy-Authenticate: NTLM", "Content-Le=
ngth: 0", NULL };
+    check_auth(other, HTTP_AUTH_NONE, NULL);
+
+    cons=
t char *none[] =3D { "Proxy-Authenticate:", "Proxy-Authenticate: , ,", NULL=
 };
+    check_auth(none, HTTP_AUTH_NONE, NULL);
+}
+
+/* the proxy offers =
Basic first: Digest must still win (RFC 7616 5=2E6) */
+static void
+test_p=
roxy_auth_strongest(void **state)
+{
+    const char *basic_first[] =3D { B=
ASIC_FIELD, PA_DIGEST DIGEST_PARAMS,
+                                  NUL=
L };
+    check_auth(basic_first, HTTP_AUTH_DIGEST, DIGEST_PARAMS);
+
+    =
const char *digest_first[] =3D { PA_DIGEST DIGEST_PARAMS, BASIC_FIELD,
+   =
                                NULL };
+    check_auth(digest_first, HTTP_=
AUTH_DIGEST, DIGEST_PARAMS);
+
+    /* of two Digest challenges, the first =
one is used */
+    const char *two_digest[] =3D { PA_DIGEST "realm=3D\"a\"=
, nonce=3D\"1\"",
+                                 PA_DIGEST "realm=3D\"b\=
", nonce=3D\"2\"", NULL };
+    check_auth(two_digest, HTTP_AUTH_DIGEST, "r=
ealm=3D\"a\", nonce=3D\"1\"");
+}
+
+/* field names, schemes and parameter =
names are case-insensitive */
+static void
+test_proxy_auth_case(void **sta=
te)
+{
+    const char *lower[] =3D { "proxy-authenticate: digest " DIGEST_=
PARAMS, NULL };
+    check_auth(lower, HTTP_AUTH_DIGEST, DIGEST_PARAMS);
+
=
+    const char *mixed[] =3D { "PROXY-AUTHENTICATE:BASIC realm=3D\"r\"", NU=
LL };
+    check_auth(mixed, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+
+    cons=
t char *lower_digest_last[] =3D { BASIC_FIELD,
+                           =
             "proxy-authenticate: Digest " DIGEST_PARAMS, NULL };
+    chec=
k_auth(lower_digest_last, HTTP_AUTH_DIGEST, DIGEST_PARAMS);
+
+    const ch=
ar *param_case[] =3D { BASIC_FIELD, PA_DIGEST "Realm=3D\"r\", NONCE=3D\"n\"=
, QOP=3D\"auth\"",
+                                 NULL };
+    check_aut=
h(param_case, HTTP_AUTH_DIGEST, "Realm=3D\"r\", NONCE=3D\"n\", QOP=3D\"auth=
\"");
+
+    const char *algor_case[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_P=
ARAMS ", Algorithm=3DSHA-256", NULL };
+    check_auth(algor_case, HTTP_AUT=
H_BASIC, "realm=3D\"r\"");
+
+    /* other fields, and schemes that only st=
art with the same letters */
+    const char *prefix[] =3D { "Proxy-Authent=
icate-Info: Basic realm=3D\"r\"",
+                             "X-Proxy-Au=
thenticate: Basic realm=3D\"r\"",
+                             "Proxy-Auth=
enticate: Basically realm=3D\"r\"",
+                             "Proxy-Au=
thenticate: Digester " DIGEST_PARAMS,
+                             "Proxy-=
Authenticate: Basic\xe9 realm=3D\"r\"",
+                             "Prox=
y-Authenticate: Digest/x " DIGEST_PARAMS, NULL };
+    check_auth(prefix, H=
TTP_AUTH_NONE, NULL);
+}
+
+/* several challenges in one field (RFC 9110 11=
=2E3, 11=2E6=2E1) */
+static void
+test_proxy_auth_list(void **state)
+{
+ =
   const char *one_field[] =3D { "Proxy-Authenticate: Basic realm=3D\"r\", =
Digest " DIGEST_PARAMS,
+                                NULL };
+    check=
_auth(one_field, HTTP_AUTH_DIGEST, DIGEST_PARAMS);
+
+    const char *diges=
t_then_basic[] =3D {
+        PA_DIGEST DIGEST_PARAMS ", Basic realm=3D\"r\=
"", NULL
+    };
+    check_auth(digest_then_basic, HTTP_AUTH_DIGEST, DIGES=
T_PARAMS);
+
+    /* token68, empty list elements, spaces before a comma */=

+    const char *token68[] =3D { "Proxy-Authenticate: Negotiate YIIBhg=3D=
=3D, , Basic realm=3D\"r\" ,",
+                              NULL };
+    =
check_auth(token68, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+
+    /* "token =3D=
 value" is an auth-param, not a new challenge; so is an
+     * element tha=
t does not start with a token */
+    const char *bws[] =3D { "Proxy-Authen=
ticate: Basic realm =3D \"r\", charset =3D \"UTF-8\", \"x\"",
+            =
              NULL };
+    check_auth(bws, HTTP_AUTH_BASIC, "realm =3D \"r\=
", charset =3D \"UTF-8\", \"x\"");
+
+    /* commas and scheme names inside=
 a quoted-string do not split */
+    const char *quoted[] =3D { PA_DIGEST =
"realm=3D\"a, Basic b=3D\\\"c, d\", nonce=3D\"n\"",
+                      =
       NULL };
+    check_auth(quoted, HTTP_AUTH_DIGEST, "realm=3D\"a, Basi=
c b=3D\\\"c, d\", nonce=3D\"n\"");
+
+    /* an unterminated quoted-string =
or a trailing backslash ends the field */
+    const char *unterminated[] =
=3D { "Proxy-Authenticate: Basic realm=3D\"r, Digest " DIGEST_PARAMS,
+    =
                               PA_DIGEST "realm=3D\"r\\", NULL };
+    chec=
k_auth(unterminated, HTTP_AUTH_BASIC, "realm=3D\"r, Digest " DIGEST_PARAMS)=
;
+}
+
+/* a Digest challenge we cannot answer must not beat Basic */
+stat=
ic void
+test_proxy_auth_digest_unusable(void **state)
+{
+    const char *=
sha256[] =3D {
+        PA_DIGEST "realm=3D\"r\", nonce=3D\"n\", algorithm=
=3DSHA-256", BASIC_FIELD, NULL
+    };
+    check_auth(sha256, HTTP_AUTH_BA=
SIC, "realm=3D\"r\"");
+
+    const char *sha256_md5[] =3D {
+        PA_DI=
GEST "realm=3D\"r\", nonce=3D\"1\", algorithm=3DSHA-256",
+        PA_DIGES=
T "realm=3D\"r\", nonce=3D\"2\", algorithm=3DMD5 , qop=3D\"auth\"", NULL
+ =
   };
+    check_auth(sha256_md5, HTTP_AUTH_DIGEST,
+               "realm=
=3D\"r\", nonce=3D\"2\", algorithm=3DMD5 , qop=3D\"auth\"");
+
+    const c=
har *md5_sess[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS ", algorithm=3DM=
D5-sess", NULL };
+    check_auth(md5_sess, HTTP_AUTH_BASIC, "realm=3D\"r\"=
");
+
+    const char *no_nonce[] =3D { BASIC_FIELD, PA_DIGEST "realm=3D\"r=
\"", NULL };
+    check_auth(no_nonce, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+=

+    const char *auth_int[] =3D { BASIC_FIELD,
+                          =
     PA_DIGEST "realm=3D\"r\", nonce=3D\"n\", qop=3D\"auth-int\"",
+       =
                        NULL };
+    check_auth(auth_int, HTTP_AUTH_BASIC, =
"realm=3D\"r\"");
+
+    const char *qop_list[] =3D {
+        BASIC_FIELD,=
 PA_DIGEST "realm=3D\"r\", nonce=3D\"n\", qop=3D\"auth-int,auth\"", NULL
+ =
   };
+    check_auth(qop_list, HTTP_AUTH_DIGEST, "realm=3D\"r\", nonce=3D\=
"n\", qop=3D\"auth-int,auth\"");
+
+    /* a proxy that offers only such a =
challenge still gets it, as before */
+    const char *only[] =3D { PA_DIGE=
ST "realm=3D\"r\", nonce=3D\"n\", algorithm=3DMD5-sess",
+                 =
          NULL };
+    check_auth(only, HTTP_AUTH_DIGEST, "realm=3D\"r\", n=
once=3D\"n\", algorithm=3DMD5-sess");
+
+    /* no qop: we would send qop=
=3Dauth anyway */
+    const char *no_qop[] =3D { BASIC_FIELD, PA_DIGEST "r=
ealm=3D\"r\", nonce=3D\"n\"", NULL };
+    check_auth(no_qop, HTTP_AUTH_BAS=
IC, "realm=3D\"r\"");
+
+    /* a quoted-pair in realm, which get_key_value=
() would keep; in opaque,
+     * which is sent back as received, it does n=
o harm */
+    const char *escaped[] =3D { BASIC_FIELD, PA_DIGEST "realm=3D=
\"a\\\"b\", nonce=3D\"n\", qop=3D\"auth\"",
+                              =
NULL };
+    check_auth(escaped, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+    co=
nst char *opaque[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS ", opaque=3D\=
"a\\\\b\"", NULL };
+    check_auth(opaque, HTTP_AUTH_DIGEST, DIGEST_PARAMS=
 ", opaque=3D\"a\\\\b\"");
+
+    /* get_key_value() would keep the spaces =
before the comma */
+    const char *spaces[] =3D { BASIC_FIELD, PA_DIGEST =
"realm=3Dr , nonce=3Dn , qop=3Dauth", NULL };
+    check_auth(spaces, HTTP_=
AUTH_BASIC, "realm=3D\"r\"");
+    const char *nonce_spaces[] =3D { BASIC_F=
IELD, PA_DIGEST "realm=3D\"r\", nonce=3Dn , qop=3Dauth", NULL };
+    check=
_auth(nonce_spaces, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+    const char *non=
ce_escaped[] =3D { BASIC_FIELD, PA_DIGEST "realm=3D\"r\", nonce=3D\"a\\\"b\=
", qop=3Dauth",
+                                    NULL };
+    check_aut=
h(nonce_escaped, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+
+    /* get_key_value=
() does not allow spaces around "=3D": it would read the
+     * realm as "=
 r" and miss the algorithm */
+    const char *bws_after[] =3D { BASIC_FIEL=
D, PA_DIGEST "nonce=3D\"n\", realm=3D r, qop=3Dauth", NULL };
+    check_au=
th(bws_after, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+    const char *bws_befor=
e[] =3D { BASIC_FIELD, PA_DIGEST "algorithm =3DSHA-256, " DIGEST_PARAMS, NU=
LL };
+    check_auth(bws_before, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+    c=
onst char *bws_later[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS ", algori=
thm =3D SHA-256", NULL };
+    check_auth(bws_later, HTTP_AUTH_BASIC, "real=
m=3D\"r\"");
+
+    /* a quote inside an unquoted value */
+    const char =
*quote[] =3D { BASIC_FIELD, PA_DIGEST "realm=3Da\"b\", nonce=3D\"n\", qop=
=3Dauth", NULL };
+    check_auth(quote, HTTP_AUTH_BASIC, "realm=3D\"r\"");=

+
+    /* the algorithm is one token: no lists, nothing shorter than MD5 *=
/
+    const char *algor_list[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS =
", algorithm=3D\"SHA-256 MD5\"",
+                                 PA_DIGES=
T DIGEST_PARAMS ", algorithm=3DM", NULL };
+    check_auth(algor_list, HTTP=
_AUTH_BASIC, "realm=3D\"r\"");
+
+    /* no MD5 in the crypto library: Dige=
st would end in a fatal error */
+    const char *no_md5[] =3D { BASIC_FIEL=
D, PA_DIGEST DIGEST_PARAMS, NULL };
+    const char *no_md5_only[] =3D { PA=
_DIGEST DIGEST_PARAMS, NULL };
+    md5_available =3D false;
+    check_aut=
h(no_md5, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+    check_auth(no_md5_only, H=
TTP_AUTH_NONE, NULL);
+    const char *basic_only[] =3D { BASIC_FIELD, NULL=
 };
+    check_auth(basic_only, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+    md5=
_available =3D true;
+
+    /* a Digest challenge from a line that was cut =
off */
+    const char *cut[] =3D { PA_DIGEST DIGEST_PARAMS ", Basic realm=
=3D\"r\"", NULL };
+    check_auth_opts(cut, true, HTTP_AUTH_BASIC, "realm=
=3D\"r\"");
+}
+
+/* values up to the length of a line reach the Digest cod=
e uncut */
+static void
+test_proxy_auth_long_values(void **state)
+{
+    =
char nonce[901];
+    char field[HTTP_AUTH_LINE_LEN];
+    memset(nonce, 'a=
', sizeof(nonce) - 1);
+    nonce[sizeof(nonce) - 1] =3D '\0';
+
+    snpri=
ntf(field, sizeof(field), PA_DIGEST "realm=3D\"r\", nonce=3D\"%s\", qop=3D\=
"auth\"", nonce);
+    const char *long_nonce[] =3D { BASIC_FIELD, field, N=
ULL };
+    struct proxy_auth_choice choice =3D { =2Emethod =3D HTTP_AUTH_N=
ONE };
+    for (const char *const *l =3D long_nonce; *l; l++)
+    {
+    =
    proxy_auth_parse_field(&choice, *l, false);
+    }
+    assert_int_equa=
l(choice=2Emethod, HTTP_AUTH_DIGEST);
+    struct gc_arena gc =3D gc_new();=

+    assert_string_equal(get_pa_var("nonce", choice=2Edata, &gc), nonce);
=
+    assert_string_equal(get_pa_var("qop", choice=2Edata, &gc), "auth");
+ =
   gc_free(&gc);
+    free(choice=2Edata);
+
+    /* the algorithm after a =
long value is still seen */
+    snprintf(field, sizeof(field), PA_DIGEST "=
realm=3D\"r\", nonce=3D\"%s\", qop=3D\"auth\", algorithm=3DSHA-256",
+     =
        nonce);
+    const char *long_sha256[] =3D { BASIC_FIELD, field, NU=
LL };
+    check_auth(long_sha256, HTTP_AUTH_BASIC, "realm=3D\"r\"");
+}
+
=
+#ifndef _WIN32
+/* the whole 407 header block, through recv_line() */
+sta=
tic void
+check_get_proxy_authenticate(const char *headers, int expect_meth=
od, const char *expect_data)
+{
+    int sv[2];
+    assert_int_equal(socke=
tpair(AF_UNIX, SOCK_STREAM, 0, sv), 0);
+    assert_int_equal(send(sv[0], h=
eaders, strlen(headers), 0), (ssize_t)strlen(headers));
+    assert_int_equ=
al(shutdown(sv[0], SHUT_WR), 0);
+
+    volatile int signal_received =3D 0;=

+    char *data =3D NULL;
+    const int method =3D get_proxy_authenticate=
(sv[1], 1, &data, &signal_received);
+    assert_int_equal(method, expect_m=
ethod);
+    if (expect_data)
+    {
+        assert_non_null(data);
+     =
   assert_string_equal(data, expect_data);
+    }
+    else
+    {
+       =
 assert_null(data);
+    }
+    free(data);
+    close(sv[0]);
+    close(s=
v[1]);
+}
+
+static void
+test_get_proxy_authenticate(void **state)
+{
+   =
 check_get_proxy_authenticate("Proxy-Authenticate: Basic realm=3D\"r\"\r\n"=

+                                 "Proxy-Authenticate: Digest " DIGEST_PAR=
AMS "\r\n"
+                                 "Content-Length: 0\r\n"
+     =
                            "\r\n",
+                                 HTTP_=
AUTH_DIGEST, DIGEST_PARAMS);
+
+    /* a Digest line too long for the buffe=
r: its end, with the algorithm,
+     * is lost, so it must not win over Ba=
sic */
+    char headers[2048];
+    char nonce[1100];
+    memset(nonce, '=
a', sizeof(nonce) - 1);
+    nonce[sizeof(nonce) - 1] =3D '\0';
+    snprin=
tf(headers, sizeof(headers),
+             "Proxy-Authenticate: Basic realm=
=3D\"r\"\r\n"
+             "Proxy-Authenticate: Digest realm=3D\"r\", nonc=
e=3D\"%s\", algorithm=3DSHA-256\r\n"
+             "\r\n",
+             no=
nce);
+    check_get_proxy_authenticate(headers, HTTP_AUTH_BASIC, "realm=3D=
\"r\"");
+
+    /* the connection ends before the empty line */
+    check_=
get_proxy_authenticate("Proxy-Authenticate: Basic realm=3D\"r\"\r\n", HTTP_=
AUTH_NONE, NULL);
+}
+#endif
+
+const struct CMUnitTest proxy_tests[] =3D {=

+    cmocka_unit_test(test_proxy_auth_single),
+    cmocka_unit_test(test_=
proxy_auth_strongest),
+    cmocka_unit_test(test_proxy_auth_case),
+    cm=
ocka_unit_test(test_proxy_auth_list),
+    cmocka_unit_test(test_proxy_auth=
_digest_unusable),
+    cmocka_unit_test(test_proxy_auth_long_values),
+#if=
ndef _WIN32
+    cmocka_unit_test(test_get_proxy_authenticate),
+#endif
+};=

+
+int
+main(void)
+{
+    openvpn_unit_test_setup();
+    return cmocka_r=
un_group_tests(proxy_tests, NULL, NULL);
+}

-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: Iae8ccf312b6817cc883f7d2f99838679a610058e
Gerr=
it-Change-Number: 2443
Gerrit-PatchSet: 1
Gerrit-Owner: Aravind O R <aravin=
dor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--SKDY/uzlbFY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Aravind O R would like Arne S=
chwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail">View Change</a></p><pr=
e class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: =
pre-wrap;">proxy: use the strongest auth scheme the proxy offers<br><br>Wit=
h &quot;auto&quot; and &quot;auto-nct&quot;, get_proxy_authenticate() takes=
 the first<br>header line that starts with exactly &quot;Proxy-Authenticate=
: Basic &quot; or<br>&quot;Proxy-Authenticate: Digest &quot;=2E A proxy tha=
t offers Basic first and<br>Digest second gets the password in clear text (=
base64), although<br>Digest was on offer, and &quot;auto-nct&quot; gives up=
 on such a proxy instead of<br>using Digest=2E RFC 7616 section 5=2E6 says =
a client MUST use the strongest<br>scheme it understands, and section 5=2E8=
 describes the matching attack:<br>a man in the middle adds a weak scheme t=
o the choices=2E Proxies do list<br>Basic first: RFC 9110 section 11=2E3 su=
ggests it as a workaround for<br>clients that cannot parse unknown schemes,=
 and Squid offers its<br>schemes in the order of its auth_param lines=2E Ch=
romium already prefers<br>Digest: it picks the challenge with the highest s=
core (Digest 2,<br>Basic 1), and so does curl with --proxy-anyauth=2E<br><b=
r>The field name and the scheme are also compared case-sensitively, so<br>a=
 Digest challenge in a &quot;proxy-authenticate:&quot; field is ignored, an=
d a<br>field with several challenges (RFC 9110 section 11=2E6=2E1), such as=
<br>&#39;Basic realm=3D&quot;x&quot;, Digest realm=3D&quot;x&quot;, nonce=
=3D&quot;n&quot;&#39;, is read as one Basic<br>challenge=2E<br><br>Look at =
all Proxy-Authenticate fields instead=2E Compare the field name<br>and the =
scheme case-insensitively, and split each field into its<br>challenges: a l=
ist element that starts with a token not followed by<br>&quot;=3D&quot; sta=
rts the next challenge, and commas inside a quoted-string do<br>not split=
=2E Keep the best challenge, the first of equally good ones, in<br>this ord=
er:<br><br> 1=2E a Digest challenge we can answer: it has realm and nonce, =
its<br>    algorithm is MD5 or absent, its qop includes &quot;auth&quot; (w=
e always<br>    send qop=3Dauth, and RFC 7616 section 3=2E4 allows that onl=
y if it was<br>    offered), and get_key_value() reads it as sent: no space=
s around<br>    &quot;=3D&quot;, and no quoted-pair, quote or trailing spac=
e in realm and<br>    nonce (get_key_value() mangles such values),<br> 2=2E=
 Basic,<br> 3=2E any other Digest challenge, or one from a line that did no=
t fit<br>    the buffer (recv_line() silently keeps only the start)=2E<br><=
br>So a Digest challenge we cannot answer never replaces Basic, and a<br>pr=
oxy that offers nothing else still gets it, as before=2E MD5-sess is<br>in =
group 3: httpdigest=2Ec hashes the binary H(A1) where RFC 7616<br>section 3=
=2E4=2E2 uses its hex form, and the response does not carry<br>algorithm=3D=
=2E If the crypto library has no MD5, Digest challenges are<br>ignored (and=
 logged), as computing the response would end OpenVPN<br>with a fatal error=
=2E<br><br>get_pa_var() now compares parameter names case-insensitively (RF=
C 9110<br>section 11=2E2), which also lets establish_http_proxy_passthru() =
see<br>&quot;Realm=3D&quot;, &quot;Algorithm=3D&quot; or &quot;Opaque=3D&qu=
ot;=2E The line buffer in<br>get_proxy_authenticate() and the value buffer =
in get_pa_var() grow<br>from 256 to 1024 bytes, and the Digest Proxy-Author=
ization line is<br>built in a buffer sized for its values instead of in the=
 512 byte line<br>buffer, so that a challenge we select is answered in full=
=2E Each<br>Proxy-Authenticate line is now logged as &quot;PROXY AUTH: =2E=
=2E=2E&quot; instead of<br>&quot;PROXY AUTH BASIC/DIGEST: =2E=2E=2E&quot; f=
or the first one=2E<br><br>If a proxy offers Digest but accepts the user&#3=
9;s credentials only with<br>Basic, OpenVPN now keeps retrying Digest, as i=
t does after a wrong<br>password, and the user has to select Basic explicit=
ly=2E That is not<br>possible for a proxy set with --http-proxy-override or=
 through the<br>management interface=2E Changes=2Emd says so; the manual sa=
ys how to<br>select Basic=2E<br><br>Add test_proxy with unit tests for the =
selection and, except on<br>Windows, for get_proxy_authenticate() reading t=
he headers from a<br>socket=2E<br><br>Tested with Squid 6=2E12 offering Bas=
ic first and Digest second: before<br>the change &quot;auto&quot; sent Basi=
c credentials and &quot;auto-nct&quot; failed, after<br>it both authenticat=
e with Digest, also when the tunnel drops and<br>OpenVPN reconnects=2E A Ba=
sic-only proxy still works with &quot;auto&quot; and is<br>still refused wi=
th &quot;auto-nct&quot;=2E<br><br>Assisted-by: Claude Code:claude-opus-5-5<=
br>Change-Id: Iae8ccf312b6817cc883f7d2f99838679a610058e<br>Signed-off-by: A=
ravind O R &lt;aravindor@gmail=2Ecom&gt;<br>---<br>M CMakeLists=2Etxt<br>M =
Changes=2Emd<br>M doc/man-sections/proxy-options=2Erst<br>M src/openvpn/pro=
xy=2Ec<br>M tests/unit_tests/openvpn/Makefile=2Eam<br>A tests/unit_tests/op=
envpn/test_proxy=2Ec<br>6 files changed, 807 insertions(+), 49 deletions(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/43/2443/1</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLi=
sts=2Etxt</span><br><span>index b655d9a=2E=2E67dc75d 100644</span><br><span=
>--- a/CMakeLists=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><s=
pan>@@ -711,6 +711,7 @@</span><br><span>         &quot;test_packet_id&quot;=
</span><br><span>         &quot;test_pkt&quot;</span><br><span>         &qu=
ot;test_provider&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        &quot;test_proxy&quot;</span><br><span>         &quot;test_socke=
t&quot;</span><br><span>         &quot;test_ssl&quot;</span><br><span>     =
    &quot;test_user_pass&quot;</span><br><span>@@ -948,6 +949,11 @@</span><=
br><span>         src/openvpn/base64=2Ec</span><br><span>         )</span><=
br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+    targe=
t_sources(test_proxy PRIVATE</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        tests/unit_tests/openvpn/mock_get_random=2Ec</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        src/openvpn/base64=2Ec</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        )</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>     target_lin=
k_libraries(test_socket PUBLIC ${RESOLV_LIBRARIES})</span><br><span>     ta=
rget_sources(test_socket PRIVATE</span><br><span>         tests/unit_tests/=
openvpn/mock_get_random=2Ec</span><br><span>diff --git a/Changes=2Emd b/Cha=
nges=2Emd</span><br><span>index a2f2a69=2E=2E8734af69 100644</span><br><spa=
n>--- a/Changes=2Emd</span><br><span>+++ b/Changes=2Emd</span><br><span>@@ =
-57,6 +57,24 @@</span><br><span>   command sources `dns_vars_file`, you can=
 remove that, the variable is no</span><br><span>   longer set=2E</span><br=
><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+* **HTTP pr=
oxy authentication uses the strongest method the proxy offers**</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+  With `--http-proxy =2E=2E=2E auto` or `auto-nct`=
, OpenVPN used the first</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+  authentication method in the proxy&#39;s reply=2E A proxy that offer=
ed Basic</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  before Di=
gest got the password in clear text, and `auto-nct` failed with</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+  it=2E OpenVPN now uses a Dige=
st challenge it can answer (MD5, qop &quot;auth&quot;)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+  whenever the proxy offers one, as Chro=
mium does, and Basic otherwise=2E</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+  It also reads lower case header names and several challenge=
s in one</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `Proxy-Au=
thenticate` header, and skips Digest challenges it cannot</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+  answer, such as SHA-256, in favour =
of one it can=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+  If a proxy offers Di=
gest but rejects OpenVPN&#39;s Digest response for your</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  account while it would accept Basic, =
OpenVPN keeps retrying Digest, as it</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+  does after a wrong password=2E Configure Basic explicitl=
y then, with an</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `a=
uthfile`, `stdin`, or `&quot;&quot;` and `&lt;http-proxy-user-pass&gt;`, in=
stead of</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  `auto`=2E=
 This is not possible for a proxy set with `--http-proxy-override`</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  or through the management =
interface (`proxy HTTP`)=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span> ## Maintainer-visible changes</span><br><span> </=
span><br><span> - The configure-time option `--enable-debug` is no longer  =
available</span><br><span>diff --git a/doc/man-sections/proxy-options=2Erst=
 b/doc/man-sections/proxy-options=2Erst</span><br><span>index 7123838=2E=2E=
f80d1e1 100644</span><br><span>--- a/doc/man-sections/proxy-options=2Erst</=
span><br><span>+++ b/doc/man-sections/proxy-options=2Erst</span><br><span>@=
@ -22,6 +22,11 @@</span><br><span>   automatically determine the authentica=
tion method, but to reject weak</span><br><span>   authentication protocols=
 such as HTTP Basic Authentication=2E</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+  If the proxy offers both Basic and Di=
gest, OpenVPN uses a Digest</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+  challenge it can answer (MD5, qop &quot;auth&quot;) rather than B=
asic=2E To use</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Bas=
ic with such a proxy, give an ``authfile`` or :code:`stdin` instead</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+  of :code:`auto`=2E</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>   Exampl=
es:</span><br><span>   ::</span><br><span> </span><br><span>diff --git a/sr=
c/openvpn/proxy=2Ec b/src/openvpn/proxy=2Ec</span><br><span>index 437733e=
=2E=2E2653c15 100644</span><br><span>--- a/src/openvpn/proxy=2Ec</span><br>=
<span>+++ b/src/openvpn/proxy=2Ec</span><br><span>@@ -40,6 +40,9 @@</span><=
br><span> </span><br><span> #define UP_TYPE_PROXY &quot;HTTP Proxy&quot;</s=
pan><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* l=
ongest Proxy-Authenticate line and Digest parameter value we read */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+#define HTTP_AUTH_LINE_LEN=
 1024</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><sp=
an> struct http_proxy_options *</span><br><span> init_http_proxy_options_on=
ce(struct http_proxy_options **hpo, struct gc_arena *gc)</span><br><span> {=
</span><br><span>@@ -317,47 +320,6 @@</span><br><span> }</span><br><span> #=
endif</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-/*</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * Extract the Pr=
oxy-Authenticate header from the stream=2E</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">- * Consumes all headers=2E</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">- */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-static int</span><br><span style=3D"color: hsl(0, 100%, 40%);">-get=
_proxy_authenticate(socket_descriptor_t sd, int timeout, char **data,</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-                       vola=
tile int *signal_received)</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-{</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    char buf[25=
6];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int ret =3D HT=
TP_AUTH_NONE;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    whil=
e (true)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        if (!recv_line(sd, bu=
f, sizeof(buf), timeout, true, NULL, signal_received))</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-            free(*data);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            *data =3D NULL;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            return HTTP_AUTH_NONE;</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-        chomp(buf);</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-        if (!strlen(buf))</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            return ret;</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, =
100%, 40%);">-        if (ret =3D=3D HTTP_AUTH_NONE &amp;&amp; !strncmp(buf=
, &quot;Proxy-Authenticate: &quot;, 20))</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-        {</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            if (!strncmp(buf + 20, &quot;Basic &quot;, 6))</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                msg(D_PROXY, &quot;PROX=
Y AUTH BASIC: &#39;%s&#39;&quot;, buf);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-                *data =3D string_alloc(buf + 26, NULL);</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                ret =3D=
 HTTP_AUTH_BASIC;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    =
        }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
else if (!strncmp(buf + 20, &quot;Digest &quot;, 7))</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            {</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                msg(D_PROXY, &quot;PROXY AUTH DIGES=
T: &#39;%s&#39;&quot;, buf);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-                *data =3D string_alloc(buf + 27, NULL);</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-                ret =3D HTTP_AUTH_=
DIGEST;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            }<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-    }</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-}</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-</span><br><span> static void</span><br><span> store_proxy_authenticat=
e(struct http_proxy_info *p, char *data)</span><br><span> {</span><br><span=
>@@ -452,7 +414,7 @@</span><br><span> get_pa_var(const char *key, const cha=
r *pa, struct gc_arena *gc)</span><br><span> {</span><br><span>     char k[=
64];</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    char v[256];<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char v[HTTP_AUTH=
_LINE_LEN];</span><br><span>     const char *content =3D pa;</span><br><spa=
n> </span><br><span>     while (true)</span><br><span>@@ -460,7 +422,8 @@</=
span><br><span>         const int status =3D get_key_value(content, k, v, s=
izeof(k), sizeof(v), &amp;content);</span><br><span>         if (status)</s=
pan><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            if (!strcmp(key, k))</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            /* parameter names are case-insensitive (RFC 91=
10 section 11=2E2) */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            if (!strcasecmp(key, k))</span><br><span>             {</span=
><br><span>                 return string_alloc(v, gc);</span><br><span>   =
          }</span><br><span>@@ -475,13 +438,304 @@</span><br><span>        =
 {</span><br><span>             ++content;</span><br><span>         }</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        while (*content &am=
p;&amp; isspace(*content))</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        while (*content &amp;&amp; isspace((unsigned char)*content))=
</span><br><span>         {</span><br><span>             ++content;</span><=
br><span>         }</span><br><span>     }</span><br><span> }</span><br><sp=
an> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+ * Length of the token (RFC 9110=
 section 5=2E6=2E2) at the start of str=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+static size_t</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+http_token_len(const char *str)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    s=
ize_t len =3D 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 while (str[len] !=3D &#39;\0&#39;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+           &amp;&amp; (isalnum((unsigned char)str[len]) || s=
trchr(&quot;!#$%&amp;&#39;*+-=2E^_`|~&quot;, str[len])))</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        len++;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return len;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+ * Length of the list element (RFC 9110 section 5=2E6=
=2E1) at the start of str:</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ * everything up to the next comma that is not inside a quoted-strin=
g=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+static size_t</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+http_list_element_len(const char *str=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    bool quoted =3D false;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    size_t len =3D 0;</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    for (; str[len] !=3D &#=
39;\0&#39;; len++)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (quo=
ted &amp;&amp; str[len] =3D=3D &#39;\\&#39; &amp;&amp; str[len + 1] !=3D &#=
39;\0&#39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            len++;=
 /* quoted-pair */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        els=
e if (str[len] =3D=3D &#39;&quot;&#39;)</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            quoted =3D !quoted;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        else if (str[len] =3D=3D &#39;,&#39; &amp;&amp; !quoted=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            break;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    return len;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+ * Whether the comma or space separa=
ted list str contains item, compared</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * case-insensitively, as in qop=3D&quot;auth,auth-int&quo=
t;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+static bool</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+http_list_has(const char *str, const c=
har *item)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    const size_t item_len =
=3D strlen(item);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  while (*str)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        str +=3D st=
rspn(str, &quot; \t,&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        const size_t len =3D strcspn(str, &quot; \t,&quot;);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        if (len =3D=3D it=
em_len &amp;&amp; !strncasecmp(str, item, len))</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            return true;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        str +=3D len;</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+    return false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * Whether value is word, compared case-insensitively, =
ignoring the spaces</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
 * that get_key_value() keeps after an unquoted value=2E</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+http_value_is(const char *value, const char *word)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const size_t len =3D strlen(word);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    /* strncasecmp() stops at =
the end of a shorter value */</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    return !strncasecmp(value, word, len) &amp;&amp; value[len + =
strspn(value + len, &quot; \t&quot;)] =3D=3D &#39;\0&#39;;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Whether a va=
lue from get_key_value() can go into the Digest hash as is:</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ * get_key_value() keeps the backsl=
ash of a quoted-pair, and the spaces</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * before the comma after an unquoted value=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+digest_value_ok(const char *value)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    const size_t len =3D strlen(value);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    return !strpbrk(value, &quot;\\\&q=
uot;&quot;) &amp;&amp; (len =3D=3D 0 || (value[len - 1] !=3D &#39; &#39; &a=
mp;&amp; value[len - 1] !=3D &#39;\t&#39;));</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+ * Whether the auth-param at =
p has spaces around its &quot;=3D&quot;, which RFC 9110</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * section 11=2E2 allows but get_key_va=
lue() does not=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static bool</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+http_param_has_bws(const c=
har *p)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    const size_t tlen =3D http=
_token_len(p);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
onst char *eq =3D p + tlen + strspn(p + tlen, &quot; \t&quot;);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    return *eq =3D=3D &#39;=3D&=
#39; &amp;&amp; (eq !=3D p + tlen || eq[1] =3D=3D &#39; &#39; || eq[1] =3D=
=3D &#39;\t&#39;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+/*</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * Whether establish_http_proxy_passthru() can answer t=
his Digest challenge=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ * It needs realm and nonce, computes MD5 digests and sends qop=3Dauth,=
 which</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * RFC 7616 s=
ection 3=2E4 allows only if the challenge offers it=2E</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+static bool</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+digest_challenge_usable(const char *params)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const char *realm =3D get_pa_var(&quo=
t;realm&quot;, params, &amp;gc);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    const char *nonce =3D get_pa_var(&quot;nonce&quot;, params=
, &amp;gc);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t char *algor =3D get_pa_var(&quot;algorithm&quot;, params, &amp;gc);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *qop =3D g=
et_pa_var(&quot;qop&quot;, params, &amp;gc);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const bool usable =3D realm &amp;&amp; digest_=
value_ok(realm) &amp;&amp; nonce &amp;&amp; digest_value_ok(nonce)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                        &amp=
;&amp; (!algor || http_value_is(algor, &quot;MD5&quot;)) &amp;&amp; qop</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+                       =
 &amp;&amp; http_list_has(qop, &quot;auth&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    return usable;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* =
the challenge get_proxy_authenticate() has chosen so far */</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+struct proxy_auth_choice</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    int method; /* HTTP_AUTH_* */</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    int rank;   /* see proxy_auth_=
consider() */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    ch=
ar *data; /* the auth-params of the challenge, malloc&#39;ed */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Keep t=
he challenge in choice if it is better than the one there=2E  A proxy</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+ * can offer several sche=
mes, and RFC 7616 section 5=2E6 says the client MUST</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * use the strongest one it understands, =
so that the password is not sent in</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * clear text with Basic when Digest is on offer=2E  The or=
der is: a Digest</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
challenge we can answer, Basic, then a Digest challenge we cannot answer</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+ * or that recv_line()=
 cut off, which is only used if nothing else is on</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * offer, as before=2E  Of equally good chal=
lenges the first one is kept=2E</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * Without MD5 in the crypto library Digest challenges are igno=
red, as</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * computing=
 the response would end OpenVPN with a fatal error=2E</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+proxy_auth_consider(struct proxy_auth_choice *choice, const char =
*scheme, size_t scheme_len,</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+                    const char *params, size_t params_len, bool tru=
ncated, bool bws)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    int method;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (scheme_len =3D=
=3D 5 &amp;&amp; !strncasecmp(scheme, &quot;Basic&quot;, 5))</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        method =3D HTTP_AUTH_BASIC;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    else if (scheme_len =3D=3D 6 &amp;&amp; !s=
trncasecmp(scheme, &quot;Digest&quot;, 6))</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (!md_valid(&quot;MD5&quot;))</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            /* md_valid() may leave an error in the cryp=
to library&#39;s queue */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+            crypto_clear_error();</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            msg(D_PROXY, &quot;HTTP proxy: ignoring Dig=
est challenge, MD5 is not available&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            return;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+        method =3D HTTP_AUTH_DIGEST;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    while (params_len &gt; 0 &amp;&amp; (para=
ms[params_len - 1] =3D=3D &#39; &#39; || params[params_len - 1] =3D=3D &#39=
;\t&#39;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        params_len--;</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    char *data =3D malloc(params_le=
n + 1);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_ma=
lloc_return(data);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   memcpy(data, params, params_len);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    data[params_len] =3D &#39;\0&#39;;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    int rank =3D 2;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    if (method =3D=3D HTTP_AUTH_DIGEST)</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        rank =3D 3;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+        if (truncated || bws || !digest_challenge_us=
able(data))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            msg(D_=
PROXY, &quot;HTTP proxy: cannot answer Digest challenge &#39;%s&#39;%s&quot=
;, data,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
     truncated ? &quot; (line too long)&quot; : &quot;&quot;);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            rank =3D 1;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    if (rank &lt;=3D choice-&gt;rank)</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        free(data);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        return;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(c=
hoice-&gt;data);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 choice-&gt;data =3D data;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    choice-&gt;method =3D method;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    choice-&gt;rank =3D rank;</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Look at one header l=
ine from the proxy=2E  If it is a Proxy-Authenticate</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * field (RFC 9110 section 11=2E7=2E1; fi=
eld names are case-insensitive, section</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+ * 5=2E1), go through its challenges=2E  A field can ca=
rry several comma separated</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+ * challenges, each &quot;auth-scheme [ 1*SP ( token68 / #auth-para=
m ) ]&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * (sect=
ion 11=2E3): a list element that starts with a token not followed by</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+ * &quot;=3D&quot; starts =
the next challenge, other elements belong to the current one=2E</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+proxy_auth_parse_field(struct proxy_auth_choice *choice=
, const char *line, bool truncated)</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  static const char name[] =3D &quot;Proxy-Authenticate:&quot;;</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (strncasecmp(line, name,=
 sizeof(name) - 1) !=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 return;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    msg(D_PROXY, &quot;PR=
OXY AUTH: &#39;%s&#39;&quot;, line);</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  const char *value =3D line + sizeof(name) - 1;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    const char *scheme =3D NULL;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    size_t scheme_len =3D 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *params =
=3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const =
char *params_end =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    bool bws =3D false;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    whil=
e (true)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        value +=3D strspn=
(value, &quot; \t&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        const size_t len =3D http_list_element_len(value);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        const size_t tlen =3D =
http_token_len(value);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        const char *rest =3D value + tlen + strspn(value + tlen, &quot; =
\t&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        if (*value =3D=3D &#=
39;\0&#39; || (tlen &gt; 0 &amp;&amp; *rest !=3D &#39;=3D&#39;))</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            if (scheme)</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+                proxy_auth_consider(choic=
e, scheme, scheme_len, params,</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+                                    (size_t)(params_end - params=
), truncated, bws);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
      if (*value =3D=3D &#39;\0&#39;)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            {</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                return;</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            /* the scheme must be followed by a space (or end the=
 challenge) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
       const char next =3D value[tlen];</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            scheme =3D value;</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            scheme_len =3D (next =3D=3D &#39;=
 &#39; || next =3D=3D &#39;\t&#39; || next =3D=3D &#39;,&#39; || next =3D=
=3D &#39;\0&#39;) ? tlen : 0;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            params =3D rest;</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            params_end =3D value + len;</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            bws =3D http_param_has_b=
ws(rest);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        else if (len=
 &gt; 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            /* an aut=
h-param of the current challenge */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            params_end =3D value + len;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            bws =3D bws || http_param_h=
as_bws(value);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        value +=3D len;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (*value =3D=3D &#39=
;,&#39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            value++;<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Extract the best sup=
ported challenge from the Proxy-Authenticate headers</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * in the stream=2E  Consumes all headers=
=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static int</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+get_proxy_authenticate(socket_descriptor_=
t sd, int timeout, char **data,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                       volatile int *signal_received)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    char buf[HTTP_AUTH_LINE_LEN];</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    struct proxy_auth_choice choi=
ce =3D { =2Emethod =3D HTTP_AUTH_NONE };</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    while (true)</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        if (!recv_line(sd, buf, sizeof(buf), timeout, true, NULL, signa=
l_received))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            free(=
choice=2Edata);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
        return HTTP_AUTH_NONE;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        /* recv_line() keeps only the start of a line that does not fit */=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        const size_=
t len =3D strlen(buf);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        const bool truncated =3D len =3D=3D sizeof(buf) - 1 &amp;&amp; b=
uf[len - 1] !=3D &#39;\n&#39;;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        chomp(buf);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        if (!strlen(buf))</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            *data =3D choice=2Edata;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            return choice=2Emethod;</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        proxy_auth_parse_field(&amp;choice, b=
uf, truncated);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> struct http_proxy_=
info *</span><br><span> http_proxy_new(const struct http_proxy_options *o)<=
/span><br><span> {</span><br><span>@@ -776,17 +1030,23 @@</span><br><span> =
                goto error;</span><br><span>             }</span><br><span>=
 </span><br><span style=3D"color: hsl(0, 100%, 40%);">-            /* send =
digest response */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         if (!checked_snprintf(</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                    buf, sizeof(buf),</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            /* send digest response, sized for =
the parameters get_pa_var() returns */</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+            struct buffer auth =3D alloc_buf_gc(strlen(u=
sername) + strlen(realm) + strlen(nonce)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                                  + st=
rlen(uri) + strlen((const char *)cnonce)</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                                  + st=
rlen(opaque_kv) + 256,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+                                              &amp;gc);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            if (!buf_printf(</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                    &amp;au=
th,</span><br><span>                     &quot;Proxy-Authorization: Digest =
username=3D\&quot;%s\&quot;, realm=3D\&quot;%s\&quot;, nonce=3D\&quot;%s\&q=
uot;, uri=3D\&quot;%s\&quot;, qop=3D%s, nc=3D%s, cnonce=3D\&quot;%s\&quot;,=
 response=3D\&quot;%s\&quot;%s&quot;,</span><br><span>                     =
username, realm, nonce, uri, qop, nonce_count, cnonce, response, opaque_kv)=
)</span><br><span>             {</span><br><span>                 goto erro=
r;</span><br><span>             }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            msg(D_PROXY, &quot;Send to HTTP=
 proxy: &#39;%s&#39;&quot;, buf);</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-            if (!send_line_crlf(sd, buf))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(D_PROXY, &quot;Send to HT=
TP proxy: &#39;%s&#39;&quot;, BSTR(&amp;auth));</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            const bool sent =3D send_line_crlf(=
sd, BSTR(&amp;auth));</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            buf_clear(&amp;auth);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+            if (!sent)</span><br><span>             {</span=
><br><span>                 goto error;</span><br><span>             }</spa=
n><br><span>diff --git a/tests/unit_tests/openvpn/Makefile=2Eam b/tests/uni=
t_tests/openvpn/Makefile=2Eam</span><br><span>index de498d2=2E=2E836d456 10=
0644</span><br><span>--- a/tests/unit_tests/openvpn/Makefile=2Eam</span><br=
><span>+++ b/tests/unit_tests/openvpn/Makefile=2Eam</span><br><span>@@ -18,=
6 +18,7 @@</span><br><span> 	packet_id_testdriver \</span><br><span> 	pkt_t=
estdriver \</span><br><span> 	provider_testdriver \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	proxy_testdriver \</span><br><span> 	pus=
h_update_msg_testdriver \</span><br><span> 	socket_testdriver \</span><br><=
span> 	ssl_testdriver \</span><br><span>@@ -442,6 +443,19 @@</span><br><spa=
n> 	$(top_srcdir)/src/openvpn/list=2Ec \</span><br><span> 	$(top_srcdir)/sr=
c/openvpn/ssl_util=2Ec</span><br><span> </span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+proxy_testdriver_CFLAGS  =3D \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	-I$(top_srcdir)/include -I$(top_srcdir)/=
src/compat -I$(top_srcdir)/src/openvpn \</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+	@TEST_CFLAGS@ $(OPTIONAL_CRYPTO_CFLAGS)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+proxy_testdriver_LDFLAGS =3D @TES=
T_LDFLAGS@ $(SOCKETS_LIBS)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+proxy_testdriver_SOURCES =3D test_proxy=2Ec \</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+	mock_msg=2Ec test_common=2Eh \</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+	mock_get_random=2Ec \</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/compat/=
compat-strlcpy=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+	$(top_srcdir)/src/openvpn/base64=2Ec \</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/buffer=2Ec \</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdir)/src/openvpn/platfor=
m=2Ec \</span><br><span style=3D"color: hsl(120, 100%, 40%);">+	$(top_srcdi=
r)/src/openvpn/win32-util=2Ec</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> socket_testdriver_CFLAGS  =3D \</span><br><span=
> 	-I$(top_srcdir)/include -I$(top_srcdir)/src/compat -I$(top_srcdir)/src/o=
penvpn \</span><br><span> 	-DSOURCEDIR=3D\&quot;$(top_srcdir)\&quot; @TEST_=
CFLAGS@</span><br><span>diff --git a/tests/unit_tests/openvpn/test_proxy=2E=
c b/tests/unit_tests/openvpn/test_proxy=2Ec</span><br><span>new file mode 1=
00644</span><br><span>index 0000000=2E=2E72ae603</span><br><span>--- /dev/n=
ull</span><br><span>+++ b/tests/unit_tests/openvpn/test_proxy=2Ec</span><br=
><span>@@ -0,0 +1,455 @@</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+/*</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  OpenVPN =
-- An application to securely tunnel IP networks</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+ *             over a single UDP port, with su=
pport for SSL/TLS-based</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+ *             session authentication and key exchange,</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+ *             packet encryption, p=
acket authentication, and</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *             packet compression=2E</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ *  Copyright (C) 2026 Aravind O R &lt;aravindor@gmail=2Ecom&gt;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ *  This program is free software; you ca=
n redistribute it and/or modify</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ *  it under the terms of the GNU General Public License versio=
n 2</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  as published=
 by the Free Software Foundation=2E</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
*  This program is distributed in the hope that it will be useful,</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+ *  but WITHOUT ANY WARRANTY=
; without even the implied warranty of</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
=2E  See the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  GNU=
 General Public License for more details=2E</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+ *</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+ *  You should have received a copy of the GNU General Public Licens=
e along</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ *  with thi=
s program; if not, see &lt;https://www=2Egnu=2Eorg/licenses/&gt;=2E</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+ */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#ifdef HAVE_CONFIG_H</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+#include &quot;config=2Eh&quot;</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#inc=
lude &quot;syshead=2Eh&quot;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#include &=
lt;stdio=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#in=
clude &lt;stdlib=2Eh&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+#include &lt;stdarg=2Eh&gt;</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#include &lt;string=2Eh&gt;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+#include &lt;setjmp=2Eh&gt;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#include &lt;cmocka=2Eh&gt;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+#include &quot;proxy=2Ec&quot;</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+#include &quot;test_common=2Eh&quot;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+/* stubs for functions proxy=2Ec calls that thes=
e tests do not reach */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+struct signal_info siginfo_static; /* GLOBAL */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+#ifdef _WIN32</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+struct win32_signal win32_signal; /* GLOBAL */</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+win32_signal_get(struct win32_signal *ws)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    return 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+register_signal(struct signal_info *si, int sig, const char *text)=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    assert_true(0);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+int</span><br><span style=3D"color: hsl(120, 100%, 40%);">+get_server_poll=
_remaining_time(const struct event_timeout *server_poll_timeout)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    assert_true(0);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    return 0;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+get_user_pass_cr(struct user_pa=
ss *up, const char *auth_file, const char *prefix,</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                 const unsigned int flags, c=
onst char *auth_challenge)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_=
true(0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return =
false;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+purge_user_pass(struct user_pass *up, const bool force)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    assert_true(0);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+protect_user_pass(struct=
 user_pass *up)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(0);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+unprotect_user_pass(struct user_pass *up)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_true(0);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+static bool md5_available =3D tr=
ue;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+crypto_clear_error(void)</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+bool</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+md_valid(const char *digest)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    assert_string_equal(digest, &quot;MD5&quot;);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return md5_avai=
lable;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+DigestCalcHA1(const char *pszAlg, const char *pszUserName, const =
char *pszRealm,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
          const char *pszPassword, const char *pszNonce, const char *pszCNo=
nce,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              H=
ASHHEX SessionKey)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_true(0);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+void</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+DigestCalcResponse(const HASHHEX HA1, const char *pszNonce, const char =
*pszNonceCount,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
               const char *pszCNonce, const char *pszQop, const char *pszMe=
thod,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+              =
     const char *pszDigestUri, const HASHHEX HEntity, HASHHEX Response)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    assert_true(0);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/*<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * Feed the header l=
ines (NULL terminated) to proxy_auth_parse_field() the</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+ * way get_proxy_authenticate() does and=
 check the method and challenge</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+ * parameters it keeps=2E</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+ */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+check_=
auth_opts(const char *const *lines, bool truncated, int expect_method,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                const ch=
ar *expect_data)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    struct proxy_auth=
_choice choice =3D { =2Emethod =3D HTTP_AUTH_NONE };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    for (; *lines; lines++)</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        proxy_auth_parse_field(&amp;choice, *lines, truncated);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    assert_int_equal(choice=2Emethod, expect_method);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (expect_data)<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        assert_non_null(choice=2Ed=
ata);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert=
_string_equal(choice=2Edata, expect_data);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_n=
ull(choice=2Edata);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    free(choic=
e=2Edata);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+check_auth(const char *const *lines, int expect_method=
, const char *expect_data)</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_a=
uth_opts(lines, false, expect_method, expect_data);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#de=
fine DIGEST_PARAMS &quot;realm=3D\&quot;r\&quot;, nonce=3D\&quot;n\&quot;, =
qop=3D\&quot;auth\&quot;&quot;</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+#define BASIC_FIELD   &quot;Proxy-Authenticate: Basic realm=3D\&=
quot;r\&quot;&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
#define PA_DIGEST     &quot;Proxy-Authenticate: Digest &quot;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+test_proxy_auth_single(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    const char *basic[] =3D { BASIC_FIELD, NULL };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(basic, HTTP_A=
UTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    const char *digest[] =3D { PA_DIGEST DIGEST_PARAMS, NULL };</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(digest=
, HTTP_AUTH_DIGEST, DIGEST_PARAMS);</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const char *other[] =3D { &quot;Via: 1=2E1 proxy&quot;, &quot;Proxy-Authen=
ticate: Negotiate&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                            &quot;Proxy-Authenticate: NTLM&quot;, &quo=
t;Content-Length: 0&quot;, NULL };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    check_auth(other, HTTP_AUTH_NONE, NULL);</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const char *none[] =3D { &quot;Proxy-Authenticate:=
&quot;, &quot;Proxy-Authenticate: , ,&quot;, NULL };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    check_auth(none, HTTP_AUTH_NONE, NULL=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+/* the proxy offers Basic first: Digest must still win=
 (RFC 7616 5=2E6) */</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+static void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_pr=
oxy_auth_strongest(void **state)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    c=
onst char *basic_first[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS,</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                          =
        NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
check_auth(basic_first, HTTP_AUTH_DIGEST, DIGEST_PARAMS);</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    const char *digest_first[] =3D { PA_DIGEST DIGEST_PA=
RAMS, BASIC_FIELD,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                                  NULL };</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    check_auth(digest_first, HTTP_AUTH_DIGEST, DIGEST=
_PARAMS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    /* of two Digest challeng=
es, the first one is used */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    const char *two_digest[] =3D { PA_DIGEST &quot;realm=3D\&quot;=
a\&quot;, nonce=3D\&quot;1\&quot;&quot;,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                                 PA_DIGEST &quot;realm=
=3D\&quot;b\&quot;, nonce=3D\&quot;2\&quot;&quot;, NULL };</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    check_auth(two_digest, HTTP_AUTH=
_DIGEST, &quot;realm=3D\&quot;a\&quot;, nonce=3D\&quot;1\&quot;&quot;);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+/* field names, schemes and parameter names are case-insensi=
tive */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_proxy_auth_case=
(void **state)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *lower[]=
 =3D { &quot;proxy-authenticate: digest &quot; DIGEST_PARAMS, NULL };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(lower, HTT=
P_AUTH_DIGEST, DIGEST_PARAMS);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cons=
t char *mixed[] =3D { &quot;PROXY-AUTHENTICATE:BASIC realm=3D\&quot;r\&quot=
;&quot;, NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 check_auth(mixed, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    const char *lower_digest_last[] =3D =
{ BASIC_FIELD,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
                                   &quot;proxy-authenticate: Digest &quot; =
DIGEST_PARAMS, NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    check_auth(lower_digest_last, HTTP_AUTH_DIGEST, DIGEST_PARAMS);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const char *param_case[] =3D { BASIC_=
FIELD, PA_DIGEST &quot;Realm=3D\&quot;r\&quot;, NONCE=3D\&quot;n\&quot;, QO=
P=3D\&quot;auth\&quot;&quot;,</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+                                 NULL };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    check_auth(param_case, HTTP_AUTH_DIGEST,=
 &quot;Realm=3D\&quot;r\&quot;, NONCE=3D\&quot;n\&quot;, QOP=3D\&quot;auth\=
&quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *algor_ca=
se[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS &quot;, Algorithm=3DSHA-256=
&quot;, NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
check_auth(algor_case, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    /* other fields, and schemes tha=
t only start with the same letters */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    const char *prefix[] =3D { &quot;Proxy-Authenticate-I=
nfo: Basic realm=3D\&quot;r\&quot;&quot;,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                             &quot;X-Proxy-Authentica=
te: Basic realm=3D\&quot;r\&quot;&quot;,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                             &quot;Proxy-Authenticate:=
 Basically realm=3D\&quot;r\&quot;&quot;,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                             &quot;Proxy-Authenticate=
: Digester &quot; DIGEST_PARAMS,</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+                             &quot;Proxy-Authenticate: Basic\x=
e9 realm=3D\&quot;r\&quot;&quot;,</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                             &quot;Proxy-Authenticate: Digest=
/x &quot; DIGEST_PARAMS, NULL };</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    check_auth(prefix, HTTP_AUTH_NONE, NULL);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+/* several challenges in one field (RFC 9110 11=2E3, 11=2E6=2E1) */</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+test_proxy_auth_list(void **state=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const char *one_field[] =3D { &q=
uot;Proxy-Authenticate: Basic realm=3D\&quot;r\&quot;, Digest &quot; DIGEST=
_PARAMS,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+           =
                     NULL };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    check_auth(one_field, HTTP_AUTH_DIGEST, DIGEST_PARAMS);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    const char *digest_then_basic[] =3D {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        PA_DIGEST DIGES=
T_PARAMS &quot;, Basic realm=3D\&quot;r\&quot;&quot;, NULL</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    };</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    check_auth(digest_then_basic, HTTP_AUTH_DIGES=
T, DIGEST_PARAMS);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* token68, empt=
y list elements, spaces before a comma */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const char *token68[] =3D { &quot;Proxy-Authentic=
ate: Negotiate YIIBhg=3D=3D, , Basic realm=3D\&quot;r\&quot; ,&quot;,</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                         =
     NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    che=
ck_auth(token68, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    /* &quot;token =3D value&quot; is an =
auth-param, not a new challenge; so is an</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+     * element that does not start with a token */</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *bws[] =
=3D { &quot;Proxy-Authenticate: Basic realm =3D \&quot;r\&quot;, charset =
=3D \&quot;UTF-8\&quot;, \&quot;x\&quot;&quot;,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+                          NULL };</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+    check_auth(bws, HTTP_AUTH_BAS=
IC, &quot;realm =3D \&quot;r\&quot;, charset =3D \&quot;UTF-8\&quot;, \&quo=
t;x\&quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* commas and sc=
heme names inside a quoted-string do not split */</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    const char *quoted[] =3D { PA_DIGEST &quo=
t;realm=3D\&quot;a, Basic b=3D\\\&quot;c, d\&quot;, nonce=3D\&quot;n\&quot;=
&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
                 NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    check_auth(quoted, HTTP_AUTH_DIGEST, &quot;realm=3D\&quot;a, Basic=
 b=3D\\\&quot;c, d\&quot;, nonce=3D\&quot;n\&quot;&quot;);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    /* an unterminated quoted-string or a trailing back=
slash ends the field */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    const char *unterminated[] =3D { &quot;Proxy-Authenticate: Basic re=
alm=3D\&quot;r, Digest &quot; DIGEST_PARAMS,</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+                                   PA_DIGEST &quot=
;realm=3D\&quot;r\\&quot;, NULL };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    check_auth(unterminated, HTTP_AUTH_BASIC, &quot;realm=3D=
\&quot;r, Digest &quot; DIGEST_PARAMS);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* a Digest chall=
enge we cannot answer must not beat Basic */</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+test_proxy_auth_digest_unusable(void **state)</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    const char *sha256[] =3D {</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        PA_DIGEST &quot;realm=3D\&quot;=
r\&quot;, nonce=3D\&quot;n\&quot;, algorithm=3DSHA-256&quot;, BASIC_FIELD, =
NULL</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(sha256, HTTP_=
AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+    const char *sha256_md5[] =3D {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        PA_DIGEST &quot;realm=3D\&quot;r\&quot;, =
nonce=3D\&quot;1\&quot;, algorithm=3DSHA-256&quot;,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        PA_DIGEST &quot;realm=3D\&quot;r\=
&quot;, nonce=3D\&quot;2\&quot;, algorithm=3DMD5 , qop=3D\&quot;auth\&quot;=
&quot;, NULL</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    };<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(sha25=
6_md5, HTTP_AUTH_DIGEST,</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+               &quot;realm=3D\&quot;r\&quot;, nonce=3D\&quot;2\&quot;,=
 algorithm=3DMD5 , qop=3D\&quot;auth\&quot;&quot;);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    const char *md5_sess[] =3D { BASIC_FIELD, PA_DIGEST DIGE=
ST_PARAMS &quot;, algorithm=3DMD5-sess&quot;, NULL };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    check_auth(md5_sess, HTTP_AUTH_BASIC,=
 &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    const char *no_nonce[] =3D { BASIC_FIELD, PA_DIGEST &quot;realm=3D\&quo=
t;r\&quot;&quot;, NULL };</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    check_auth(no_nonce, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quo=
t;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    const char *auth_int[] =
=3D { BASIC_FIELD,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
                              PA_DIGEST &quot;realm=3D\&quot;r\&quot;, nonc=
e=3D\&quot;n\&quot;, qop=3D\&quot;auth-int\&quot;&quot;,</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+                               NULL };=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(auth=
_int, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    const char *qop_list[] =3D {</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+        BASIC_FIELD, PA_DIGEST &quot;rea=
lm=3D\&quot;r\&quot;, nonce=3D\&quot;n\&quot;, qop=3D\&quot;auth-int,auth\&=
quot;&quot;, NULL</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(=
qop_list, HTTP_AUTH_DIGEST, &quot;realm=3D\&quot;r\&quot;, nonce=3D\&quot;n=
\&quot;, qop=3D\&quot;auth-int,auth\&quot;&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* a proxy that offers only such a challenge still gets it,=
 as before */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    co=
nst char *only[] =3D { PA_DIGEST &quot;realm=3D\&quot;r\&quot;, nonce=3D\&q=
uot;n\&quot;, algorithm=3DMD5-sess&quot;,</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                           NULL };</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    check_auth(only, HTTP_AUTH_DIGEST,=
 &quot;realm=3D\&quot;r\&quot;, nonce=3D\&quot;n\&quot;, algorithm=3DMD5-se=
ss&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    /* no qop: we would send=
 qop=3Dauth anyway */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    const char *no_qop[] =3D { BASIC_FIELD, PA_DIGEST &quot;realm=3D\&quo=
t;r\&quot;, nonce=3D\&quot;n\&quot;&quot;, NULL };</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    check_auth(no_qop, HTTP_AUTH_BASIC, &quo=
t;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /=
* a quoted-pair in realm, which get_key_value() would keep; in opaque,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+     * which is sent bac=
k as received, it does no harm */</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    const char *escaped[] =3D { BASIC_FIELD, PA_DIGEST &quot;=
realm=3D\&quot;a\\\&quot;b\&quot;, nonce=3D\&quot;n\&quot;, qop=3D\&quot;au=
th\&quot;&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                           NULL };</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    check_auth(escaped, HTTP_AUTH_BASIC, &quot;realm=3D\&quo=
t;r\&quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   const char *opaque[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS &quot;, =
opaque=3D\&quot;a\\\\b\&quot;&quot;, NULL };</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    check_auth(opaque, HTTP_AUTH_DIGEST, DIGEST_PA=
RAMS &quot;, opaque=3D\&quot;a\\\\b\&quot;&quot;);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* get_key_value() would keep the spaces before the comma *=
/</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *sp=
aces[] =3D { BASIC_FIELD, PA_DIGEST &quot;realm=3Dr , nonce=3Dn , qop=3Daut=
h&quot;, NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 check_auth(spaces, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *nonc=
e_spaces[] =3D { BASIC_FIELD, PA_DIGEST &quot;realm=3D\&quot;r\&quot;, nonc=
e=3Dn , qop=3Dauth&quot;, NULL };</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    check_auth(nonce_spaces, HTTP_AUTH_BASIC, &quot;realm=3D\=
&quot;r\&quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    const char *nonce_escaped[] =3D { BASIC_FIELD, PA_DIGEST &quot;realm=
=3D\&quot;r\&quot;, nonce=3D\&quot;a\\\&quot;b\&quot;, qop=3Dauth&quot;,</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
              NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    check_auth(nonce_escaped, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&qu=
ot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+    /* get_key_value() does=
 not allow spaces around &quot;=3D&quot;: it would read the</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+     * realm as &quot; r&quot; and =
miss the algorithm */</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+    const char *bws_after[] =3D { BASIC_FIELD, PA_DIGEST &quot;nonce=3D\&=
quot;n\&quot;, realm=3D r, qop=3Dauth&quot;, NULL };</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    check_auth(bws_after, HTTP_AUTH_BASIC=
, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    const char *bws_before[] =3D { BASIC_FIELD, PA_DIGE=
ST &quot;algorithm =3DSHA-256, &quot; DIGEST_PARAMS, NULL };</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    check_auth(bws_before, HTTP_AU=
TH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    const char *bws_later[] =3D { BASIC_FIELD, =
PA_DIGEST DIGEST_PARAMS &quot;, algorithm =3D SHA-256&quot;, NULL };</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(bws_later, =
HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    /* a quote inside an unquoted value */</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+    const char *quote[] =3D { BASIC_=
FIELD, PA_DIGEST &quot;realm=3Da\&quot;b\&quot;, nonce=3D\&quot;n\&quot;, q=
op=3Dauth&quot;, NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    check_auth(quote, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&q=
uot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+    /* the algorithm is one toke=
n: no lists, nothing shorter than MD5 */</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    const char *algor_list[] =3D { BASIC_FIELD, PA_DIG=
EST DIGEST_PARAMS &quot;, algorithm=3D\&quot;SHA-256 MD5\&quot;&quot;,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+                        =
         PA_DIGEST DIGEST_PARAMS &quot;, algorithm=3DM&quot;, NULL };</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    check_auth(algor_list=
, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    /* no MD5 in the crypto library: Digest would end in =
a fatal error */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 const char *no_md5[] =3D { BASIC_FIELD, PA_DIGEST DIGEST_PARAMS, NULL };</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *no_md=
5_only[] =3D { PA_DIGEST DIGEST_PARAMS, NULL };</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+    md5_available =3D false;</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    check_auth(no_md5, HTTP_AUTH_BASIC=
, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+    check_auth(no_md5_only, HTTP_AUTH_NONE, NULL);</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    const char *basic_on=
ly[] =3D { BASIC_FIELD, NULL };</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    check_auth(basic_only, HTTP_AUTH_BASIC, &quot;realm=3D\&quo=
t;r\&quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   md5_available =3D true;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* a Dig=
est challenge from a line that was cut off */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    const char *cut[] =3D { PA_DIGEST DIGEST_PARA=
MS &quot;, Basic realm=3D\&quot;r\&quot;&quot;, NULL };</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    check_auth_opts(cut, true, HTTP_AUT=
H_BASIC, &quot;realm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* values =
up to the length of a line reach the Digest code uncut */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+static void</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+test_proxy_auth_long_values(void **state)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    char nonce[901];</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    char field[HTTP_AUTH_LINE_LEN];</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    memset(nonce, &#39;a=
&#39;, sizeof(nonce) - 1);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    nonce[sizeof(nonce) - 1] =3D &#39;\0&#39;;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    snprintf(field, sizeof(field), PA_DIGEST &quot;realm=3D\=
&quot;r\&quot;, nonce=3D\&quot;%s\&quot;, qop=3D\&quot;auth\&quot;&quot;, n=
once);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    const cha=
r *long_nonce[] =3D { BASIC_FIELD, field, NULL };</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    struct proxy_auth_choice choice =3D { =2E=
method =3D HTTP_AUTH_NONE };</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    for (const char *const *l =3D long_nonce; *l; l++)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        proxy_auth_parse_field(&amp;choice, *=
l, false);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    assert_int_equal(ch=
oice=2Emethod, HTTP_AUTH_DIGEST);</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    struct gc_arena gc =3D gc_new();</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_string_equal(get_pa_var(&quot;non=
ce&quot;, choice=2Edata, &amp;gc), nonce);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    assert_string_equal(get_pa_var(&quot;qop&quot;, =
choice=2Edata, &amp;gc), &quot;auth&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    gc_free(&amp;gc);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    free(choice=2Edata);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+    /* the algorithm after a long value is still seen */</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    snprintf(field, sizeof=
(field), PA_DIGEST &quot;realm=3D\&quot;r\&quot;, nonce=3D\&quot;%s\&quot;,=
 qop=3D\&quot;auth\&quot;, algorithm=3DSHA-256&quot;,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+             nonce);</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    const char *long_sha256[] =3D { BASI=
C_FIELD, field, NULL };</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    check_auth(long_sha256, HTTP_AUTH_BASIC, &quot;realm=3D\&quot;r\&qu=
ot;&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+#ifndef _WIN32</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+/* the whole 407 header block, through recv_line()=
 */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+check_get_proxy_authenti=
cate(const char *headers, int expect_method, const char *expect_data)</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    int sv[2];</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+    assert_int_equal(socketpair(AF_UNIX, SOCK_=
STREAM, 0, sv), 0);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    assert_int_equal(send(sv[0], headers, strlen(headers), 0), (ssize_t)str=
len(headers));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    a=
ssert_int_equal(shutdown(sv[0], SHUT_WR), 0);</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    volatile int signal_received =3D 0;</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    char *data =3D NULL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    const int method =3D get_proxy_authen=
ticate(sv[1], 1, &amp;data, &amp;signal_received);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+    assert_int_equal(method, expect_method);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (expect_data=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        assert_non_null(data);</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        assert_string=
_equal(data, expect_data);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    els=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        assert_null(data);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    free(data);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    close(sv[0]);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    close(sv[1]);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+sta=
tic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+test_get_pr=
oxy_authenticate(void **state)</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+{</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    che=
ck_get_proxy_authenticate(&quot;Proxy-Authenticate: Basic realm=3D\&quot;r\=
&quot;\r\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
                              &quot;Proxy-Authenticate: Digest &quot; DIGES=
T_PARAMS &quot;\r\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+                                 &quot;Content-Length: 0\r\n&quot;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                      =
           &quot;\r\n&quot;,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                                 HTTP_AUTH_DIGEST, DIGEST_PARAMS);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    /* a Digest line too long for the =
buffer: its end, with the algorithm,</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+     * is lost, so it must not win over Basic */</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    char headers[2048];</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    char nonce[1100];</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    memset(nonce, &#39;=
a&#39;, sizeof(nonce) - 1);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    nonce[sizeof(nonce) - 1] =3D &#39;\0&#39;;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+    snprintf(headers, sizeof(headers),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+             &quot;Pr=
oxy-Authenticate: Basic realm=3D\&quot;r\&quot;\r\n&quot;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+             &quot;Proxy-Authenticate=
: Digest realm=3D\&quot;r\&quot;, nonce=3D\&quot;%s\&quot;, algorithm=3DSHA=
-256\r\n&quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
        &quot;\r\n&quot;,</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+             nonce);</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    check_get_proxy_authenticate(headers, HTTP_AUTH_BASIC, &quot;rea=
lm=3D\&quot;r\&quot;&quot;);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    /* the=
 connection ends before the empty line */</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    check_get_proxy_authenticate(&quot;Proxy-Authenti=
cate: Basic realm=3D\&quot;r\&quot;\r\n&quot;, HTTP_AUTH_NONE, NULL);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+#endif</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+const struct CMUnitTest proxy_tests[] =3D {</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    cmocka_unit_test(test_proxy_auth_single),</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(te=
st_proxy_auth_strongest),</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    cmocka_unit_test(test_proxy_auth_case),</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+    cmocka_unit_test(test_proxy_auth_list),</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(=
test_proxy_auth_digest_unusable),</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    cmocka_unit_test(test_proxy_auth_long_values),</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+#ifndef _WIN32</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+    cmocka_unit_test(test_get_proxy=
_authenticate),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#end=
if</span><br><span style=3D"color: hsl(120, 100%, 40%);">+};</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+int</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+main(void)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+{</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+    openvpn_unit_test=
_setup();</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    return=
 cmocka_run_group_tests(proxy_tests, NULL, NULL);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+}</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Demail">change 244=
3</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2443?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
Iae8ccf312b6817cc883f7d2f99838679a610058e </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2443 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Aravind O R &lt=
;aravindor@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforg=
e=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schw=
abe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--SKDY/uzlbFY=--


--===============7511451060720581784==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7511451060720581784==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7511451060720581784==--

