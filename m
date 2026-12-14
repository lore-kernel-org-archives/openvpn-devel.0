Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A58606A684
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lsfGB2W3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=T8AToLNw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QUjZk3QO;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WX9T9z9X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=UeMwmy1TUZJXnOV9mGDvepuVihVK4hDv1E1lLyZCvYM=; b=lsfGB2W3IpSQ50zlsgxaimDV/a
	pBEm0vXiCz6VwwakTRk3nqqgjzQzzQJa2UOJSr2aDDnuf/gyzBHEhPHo9QpbsFrTHl7Ki55X+zSxv
	1FRtQq1bh5ALQqrg9ueJh4xnjIy76erozQRKXj+nNm6sqbQxeffgnBdDMu8YVxwPFhK4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdA1G-000000001kG-1jTC;
	Mon, 14 Dec 2026 17:39:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdA0q-000000001ij-2aYC
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:39:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HgfB1EuaAwJ8Od2tLZD0ypJw5PdHl3f0fk3rWf4qxqc=; b=T8AToLNwbrTLRcM8cVa5pTVQgw
 sEB8Xq3las3RGfoOQ/zwQGdT+brAdbZ/8rjN9Ez2BpG0cANbqR6czznxYOBcDIPW4dOxdjnM59yhB
 BpBLYyU5+B+pR3nuinHJpKcHx7e+V2RXkx8rGzJxx8VZxheJ8XFi76zEP8+5IxsRdp2Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=HgfB1EuaAwJ8Od2tLZD0ypJw5PdHl3f0fk3rWf4qxqc=; b=QUjZk3QOsLa9dEmDMd7JwCwmN4
 XzscHakpMdTnYMqIUndwagjx1l/U4IwheSf/Knxzsei0IRicSuqww/j4ydom66Cw/E8ZTpAxbvv0t
 IzA5HPlyjMQ2nw2RHCxgHH1LZCQuXXTctO1LB0CTBqIHCqCeORTlV6JxKOvd9b4tvLjE=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdA0o-000000000ch-3V0P for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:39:00 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so22310235e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 09:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797269932; x=1797874732; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HgfB1EuaAwJ8Od2tLZD0ypJw5PdHl3f0fk3rWf4qxqc=;
 b=WX9T9z9XdhqJpNmIAmvsbg47TTw/h+Bi1TspWgYHqjECeguJm3gCLbjPQzXeXncxZk
 /sqHcnTAEhPUL/KxXKDiZExhC2s6+F0yEfmtI37r+43rvivfvKmZOMN+2tqpmwHMWw+e
 YJK+DsGS4OwApx1MvjZTku5TtojjnfXiw/GOWYU01XmBm+FQu9mxQov1zqEdAN02lDBZ
 WjXMB43+5ArTSii+vs3hOEpE1vsemVJdOFG8wZdomSPg/gMUxxJRFKpsOK8c+cpUbwz+
 TBRbOzwLxskI6+dqnqIZNVDALoxAMiIx5QeYAFUtuJH7B5oFSka3EBhykqmmJMYalr/s
 Nwbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269932; x=1797874732;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HgfB1EuaAwJ8Od2tLZD0ypJw5PdHl3f0fk3rWf4qxqc=;
 b=ZORuHtU+P7dU1Mq8JdFmFUIpPemjSj/q8l+RDay/vq6XtKMjWoUqCLIGbiUYSbRAIR
 5OboMwQryLYvovuquIOalBz2MeaSoI+XrSKJpytiNYvDSzddioiIXK952gmPkj/K4ywh
 4gdyMclm74Krd/gZrZOBImWf78bnSANi7Gr8+ethD5pG19RNn7ZTEDxgp0WHNFs+W4Vn
 gyrahZ5RmR7eOgvupFdogP/mv2ed4/+AzWdL7Z2GcCNnPrW5hE7/1PHAmjan5+/dy8Bf
 xTpBBYCw1/y5r73tG4cfg/kcI6i87djO6YEBPOdLRzkS2UZqHEoGk3qWcN682VPKtIOG
 Fqwg==
X-Gm-Message-State: APuU4Z8FXbRO70fFeZn4+jN0TH/cjzXeek7UpuznxA9v1hobWlSQfuX3
 UlHmtZXn/gsc9aA00+7JWu9cYubV6XMd6DSlFLjGuhGo5aYLYTvQSiX/c7BBT0N9o4q31+xQ3zb
 +oTLzSuDpUfOfTI9svqCPxEPGd4qzLE/Y3fqwfQ6YgD1Nb7GVgddj1vPzwiQwUL47pMT6
X-Gm-Gg: AZFdTZe8B98dxmxwxR8H2pQuhRUkWPer5TTU7bj8eb+AvngOBaPOfuTxFNuBi/8DbR/
 J3MNoeNNxuGeM6pNXVJudWMIkGeA1uw/y/GzRzQ2Df6nZvK3efmslYiCr+uzGjPZ5KHfKQNPqgm
 7+EDPBjQNWQctm9D6inKUdgMEq7esHc+DbXVYuqWU42vffychyy2CnYO59twDTWA5irkeY5OTQq
 GNEl+r6sdDFuQAFkbFknAvYpzkdYiiQlnh40pKaXOjNadHOQ5drs0FWfZYcdrk0t/DTwy68pMqf
 Hm7YeTxJK6//NOs8Efcv8TVBVsU9+3++fwVJ4nfPeKOyTZ7kjzfnIRWuchLOjUy69SsMqyhmkev
 84QBkqrs14IkFeWz0JZBu6BkPwn/MYufGlTiXXW2PwtAcywE+L7XUjatKGO0VZrb5MQn9x9a/zA
 FzA4f+f8ROcfq9FqS+5haeeD7sndeZ1oa9Eic8S/ZhZjSMUYZOqe0Msy1CiPh7wxT0ySZeJPPXj
 mO86IeCbCHNZpzv6mgpO66CoawZKiht2fd3KKjkQD6DU8KOtoSopXkjWO4fDPjHC96Po8k+mm8D
 p42TD2kLtMJRAvwdqbAc3BEgR4r/HpH9hSMuybq2AX5eSKQehB49+rntFSKr9gQDmvxC4FA1NvV
 VLa3aIpBYq8922WwtCde95Df0eyJVryVj3OAcF6stj4z8s745m0YCFlEwBIsJRTZkEW9v/tiIbt
 1QYeP2O648WjufAuMyhAMrIfdlCc8yuF5Ig4ZQQJ0YdvrjIrxe4D7euPFFrCA=
X-Received: by 2002:a05:600c:5397:b0:4bd:87f3:b2c0 with SMTP id
 5b1f17b1804b1-4bd87f3b4efmr37019135e9.2.1797269932041; 
 Mon, 14 Dec 2026 09:38:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c8d4sm16951305e9.4.2026.12.14.09.38.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:38:51 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 17:38:51 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27
X-Gerrit-Change-Number: 2430
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2430?usp=email>
X-Gerrit-Commit: 78061186bad46a7355dbaa85bcc0a9a95aefbf14
References: <gerrit.1797269930000.I0af2c02204e46d48fbd06c479efdd0f397206e27@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY5OTMwMDAwLkkwYWYyYzAyMjA0ZTQ2ZDQ4ZmJkMDZjNDc5ZWZkZDBmMzk3MjA2ZTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5f21917e1f194be02773681d7ce3847205e54795-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdA0o-000000000ch-3V0P
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: unit_tests: Fix
 build with CMocka 2.0.5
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
Content-Type: multipart/mixed; boundary="===============8704399602958184524=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8704399602958184524==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vkhXLSGVgTk="; charset=UTF-8

--vkhXLSGVgTk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2430?usp=3Demail

to review the following change=2E
=


Change subject: unit_tests: Fix build with CMocka 2=2E0=2E5
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

unit_tests: Fix build wit=
h CMocka 2=2E0=2E5

CMocka 2=2E0=2E5 reverted the line argument of mock_ass=
ert() to int,
so use size_t only for 2=2E0=2E3 and 2=2E0=2E4=2E

Change-Id:=
 I0af2c02204e46d48fbd06c479efdd0f397206e27
Signed-off-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
---
M tests/unit_tests/openvpn/test_common=2Eh
1 fil=
e changed, 3 insertions(+), 2 deletions(-)



  git pull ssh://gerrit=2Eope=
nvpn=2Enet:29418/openvpn refs/changes/30/2430/1

diff --git a/tests/unit_te=
sts/openvpn/test_common=2Eh b/tests/unit_tests/openvpn/test_common=2Eh
inde=
x e8bdf88=2E=2E970aea1 100644
--- a/tests/unit_tests/openvpn/test_common=2E=
h
+++ b/tests/unit_tests/openvpn/test_common=2Eh
@@ -61,8 +61,9 @@
 
 #incl=
ude <cmocka_version=2Eh>
 
-/* handle differences in different 2=2Ex versio=
ns */
-#if CMOCKA_VERSION_INT >=3D CM_VERSION_INT(2, 0, 3)
+/* mock_assert(=
) takes a size_t line only in 2=2E0=2E3 and 2=2E0=2E4 */
+#if CMOCKA_VERSIO=
N_INT >=3D CM_VERSION_INT(2, 0, 3) \
+    && CMOCKA_VERSION_INT < CM_VERSIO=
N_INT(2, 0, 5)
 typedef size_t ovpn_cmocka_line_t;
 #else
 typedef int ovpn=
_cmocka_line_t;

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2430?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
0af2c02204e46d48fbd06c479efdd0f397206e27
Gerrit-Change-Number: 2430
Gerrit-=
PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>

--vkhXLSGVgTk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">unit_tests: Fix build with CMocka 2=2E0=2E5<br><br>CMoc=
ka 2=2E0=2E5 reverted the line argument of mock_assert() to int,<br>so use =
size_t only for 2=2E0=2E3 and 2=2E0=2E4=2E<br><br>Change-Id: I0af2c02204e46=
d48fbd06c479efdd0f397206e27<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt;<br>---<br>M tests/unit_tests/openvpn/test_common=2Eh<br>1 =
file changed, 3 insertions(+), 2 deletions(-)<br><br></pre><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/30/2430/1</p=
re><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/tests/unit_tests/openvpn/test_common=2Eh b/tests/unit_te=
sts/openvpn/test_common=2Eh</span><br><span>index e8bdf88=2E=2E970aea1 1006=
44</span><br><span>--- a/tests/unit_tests/openvpn/test_common=2Eh</span><br=
><span>+++ b/tests/unit_tests/openvpn/test_common=2Eh</span><br><span>@@ -6=
1,8 +61,9 @@</span><br><span> </span><br><span> #include &lt;cmocka_version=
=2Eh&gt;</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-/* handle differences in different 2=2Ex versions */</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-#if CMOCKA_VERSION_INT &gt;=3D CM_VERSI=
ON_INT(2, 0, 3)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+/* m=
ock_assert() takes a size_t line only in 2=2E0=2E3 and 2=2E0=2E4 */</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+#if CMOCKA_VERSION_INT &gt;=
=3D CM_VERSION_INT(2, 0, 3) \</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    &amp;&amp; CMOCKA_VERSION_INT &lt; CM_VERSION_INT(2, 0, 5)</s=
pan><br><span> typedef size_t ovpn_cmocka_line_t;</span><br><span> #else</s=
pan><br><span> typedef int ovpn_cmocka_line_t;</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2430?usp=3Demai=
l">change 2430</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2430?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<d=
iv style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"dis=
play:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerri=
t-Change-Id: I0af2c02204e46d48fbd06c479efdd0f397206e27 </div>
<div style=3D=
"display:none"> Gerrit-Change-Number: 2430 </div>
<div style=3D"display:non=
e"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bod=
y></html>
--vkhXLSGVgTk=--


--===============8704399602958184524==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8704399602958184524==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8704399602958184524==--

