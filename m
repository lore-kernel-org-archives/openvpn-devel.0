Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C077D606A683
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mxYJP9yn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RVNAb70r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=X/masp3u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=N3JwkG0I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=D9glxvhdMEynSPMN1a9Sk6/MUMxX96axnq8NuWsODW4=; b=mxYJP9yn3P9SjagZMwZ6IzQkOx
	rmQRhYXNWJMmCZB4Eia+rAuoPksZQXq/7Pc2Cl7Foh0N9FTlA6ppQILQHcqrh/CeoAiEUFopXI22q
	PhbfIeHtWFCn7J2bx2JyJW64WEz3rYetW9Y1YUfAdC5cDym0mTj8EvuZmXCcQ3IAaZhc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiy3Y-000000007DM-3AJt;
	Wed, 30 Dec 2026 18:05:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiy3X-000000007DF-0diQ
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:05:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:Date:From
 :Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Xov2q6NNem94cUUHli495ztwtwiCV9Zzwnwr621QVaM=; b=RVNAb70rFJGByI32ZhFZfccajH
 dN7vNqCCi5XTtypvrruNdX0S12ZRZWIeIWANAWGZR/+vO+nc27jkiN6UZn/FezOOUKFpn8E6ppk53
 bOCTkFxJDH2NgNj/6np21ruJRqou5sF6ZzSWULid7Sx24t3EJA1SQN0cZLgbWTxuiOb8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:Date:From:Sender:To:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Xov2q6NNem94cUUHli495ztwtwiCV9Zzwnwr621QVaM=; b=X/masp3uBjoDe+mD2Yl9tDUNW+
 OjxloqDUdOVrUZUPPVJcgT69+XKDioEaEE6Byelb6uk/jtK1yqDvCzqh7f1FTiRknbZwCGDpoxtav
 RdKmQiQs3SX4Lw8/kzniMoE5iF63zwo4dPRWsovwZR5gYQNEhsLKBQBm1HwkxQ+sd2Tw=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiy3W-000000000o5-0iPZ for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 18:05:47 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so67221865e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 10:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798653939; x=1799258739; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xov2q6NNem94cUUHli495ztwtwiCV9Zzwnwr621QVaM=;
 b=N3JwkG0ITlMkfowaLwAEM6ALuRZ9fwc4VN/rIva5qAYrc6tciaELf4qGcery/q/6Tj
 F4FyMlXV/86J3P3C3xxsFq91GDauk9Llmj8LdOT+Y2FaUKen+RaJx9SnBBk+PTFOdUNR
 ZgCj/W1z4Ro/bcEaA7111f1vruiNA5NGP+cz9RGEKfdA/cMk3ilOQufMzpaoqfBInOjS
 nvQ5sor8lIbI0HMrgO+rcMP0H6Psohi0iX8y78wG91ypwJnwUzBt5IUd8KTHh+fYCR9b
 YlYsPbFWzSeK2q8+D3Q7pQuvPXkpwuttOwzxk29LmhFBvDrEnwhmU7g/Bk1o6A9abzj5
 syGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653939; x=1799258739;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xov2q6NNem94cUUHli495ztwtwiCV9Zzwnwr621QVaM=;
 b=WOahdgqXwetAeIDkqTHxGDSiq2pAwfKNFPQQBV0ZA6Aa4sWkgH3VbOsS7Hlj6t3hEb
 P3JItlKHs5fULb96p7GPwnlxXYIeUIJrTVt0p0BNAnFhqYNnWOsu0qMeQM2RdxH+UeUo
 61yHqPAxcQbMmzAhy96qaHCiAMocP3iCkOBMO8urSopiImGXSAcw7tvfdrYuuq6d8r3x
 ATxUwu4I4ESdMhuoI9abR5JuJxd7ys7LWGmsHrvmG0EHcbbgvuNFfKrlOnRxDQKei/j6
 quoUh+FhFHYqkQdwzCbyMIYRAq0OMI/WrtQKt7b+uV+EcE0r0k8YEFGkHzkyip2AiOxq
 CwQQ==
X-Gm-Message-State: AB4q+uE9wopmmTTIUImUY+1IVcR1dgPjrz6C37MyZXSdpRBKCOQn/Usb
 LwLPyWIt9RqRjCfZV4MQtTvHPlnlp+7MDHrEbQBt4aGISxdk/TLHnwse9HeBOFwue7OF+J1SDcA
 5Y1eNpTkEeMuQ/FJvcSSfbaEgji2umKGFRhOod8wSujnsGVXNDiySydqm8ssvGWPzGx7hGHwoLN
 0skhx7bg==
X-Gm-Gg: AZFdTZfXhEeu/q/4cXpi4y9QmFhwyRt6vTWdceg4E0WkStlxzKjQdfhOStC6GvQBrdb
 06OTTCMLocrvvBxXtkCOX1yQHxvKsV/uiWqAktEaS5kxF5ogh7kSR8o+GoWR7IEcKS/0+xgbbix
 bm6SXORaLxMVlCNJO07cFwZ9Ydz/hCVLr9m3zhBSorKy0cQGU/ik+NLqjYqFh0FakiO2Yngbn3R
 wxMUudsGamaIyyWoGwBwYURmvHGYoMvXPYT490RK0nS9HPuPdu7J+CT2ZxK9s3nnppFd0BbJoq7
 cYkEBkOPkYeV3Z13dtv4l55Fvj+2agdKt3X+o8GVKpJam0z+oPUMzGbMjyAn5hh7yaj9QrmylGK
 ViTkJ96eS+QlPzLS1ykaTHeLlMemJIIqBTHNXhPgZW6Htx/kp5wsfRSIhgUhwyRU8UGDzgU8dYk
 iq99I+LSZecggKzZfXPqaIoHvcWDVw9BzeTP/RKUfOwKssnUSw9p+eNQgFd95cDFaV9cS/nQjng
 u18VEJchncXjME5KKEQXlGyerwP3Q0mNA/OszA4IeXNs5fEN4nPKNwSoZMYmOrAzxilBs5cJbJo
 FV7oUy+eQPYdcpbTRs/zX+kT99eX+RkkWgLZrDuXp1ibR2T5SSrWB6U4p3L2UXASWxtJFrcNQoJ
 50xB5wzeU27uW3jNQHrfV+smXmYm/prqv/BRxaa8E6FW6Fw5O0mCtTSE4M83IAZuNslWs+8QHK4
 jJUrkdEB4vWaSSqmHli0HyNm/ZROxMG8fjTOr6OaWQwrRqh4sqveAe5r2z3jo=
X-Received: by 2002:a05:600c:34cc:b0:4bd:bed9:22bf with SMTP id
 5b1f17b1804b1-4bdcf8c0d29mr409144525e9.16.1798653939233; 
 Wed, 30 Dec 2026 10:05:39 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm887472205e9.9.2026.12.30.10.05.38
 for <openvpn-devel@lists.sourceforge.net>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:05:38 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 18:05:38 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I0fcbcf594ca13cdbc9150d1f63b534660353e5ca
X-Gerrit-Change-Number: 2515
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2515?usp=email>
X-Gerrit-Commit: 3280ba9cda8050bee01169cfb5046e8e1e9507e9
References: <gerrit.1798653934000.I0fcbcf594ca13cdbc9150d1f63b534660353e5ca@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjUzOTM0MDAwLkkwZmNiY2Y1OTRjYTEzY2RiYzkxNTBkMWY2M2I1MzQ2NjAzNTNlNWNhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5bb82b9dd89ee3e9f3b8398a52c5ae568eb3456f-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiy3W-000000000o5-0iPZ
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: epoch: aggregate
 verification failures across active and future keys
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, openvpn-devel@lists.sourceforge.net
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8377079553139976039=="
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8377079553139976039==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/lUadR5vqKA="; charset=UTF-8

--/lUadR5vqKA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Ralf Lici has uploaded this change for review=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn-rfc/+/2515?usp=3Demail )


Change subject: epoch: aggregat=
e verification failures across active and future keys
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

epoch: aggregate verification fail=
ures across active and future keys

Because an epoch receiver attempts auth=
entication against pre-derived
future receive keys K_i+1 through K_i+j, an =
attacker who knows (or
guesses) the peer-id and key-id can target a future =
epoch with forged
packets before the remote peer ever switches to it=2E If =
that future key
reaches the 2^36 decryption verification failure hard limit=
 before
promotion, legitimate traffic will stall once the remote peer advan=
ces
to it=2E

Recommend tracking combined verification failures across the =
current and
future receive keys (excluding the retiring key) and nudging th=
e remote
peer forward one epoch at a time (sending epoch i+1) whenever the
=
aggregate exceeds a soft threshold (for example 2^35), repeating after
each=
 receive promotion until the failing keys rotate out=2E Note full
data-chan=
nel renegotiation as the fallback if any active or future key
still exceeds=
 the hard limit=2E

Change-Id: I0fcbcf594ca13cdbc9150d1f63b534660353e5ca
Si=
gned-off-by: Ralf Lici <ralf@mandelbit=2Ecom>
---
M openvpn-wire-protocol=
=2Exml
1 file changed, 35 insertions(+), 0 deletions(-)



  git pull ssh:/=
/gerrit=2Eopenvpn=2Enet:29418/openvpn-rfc refs/changes/15/2515/1

diff --gi=
t a/openvpn-wire-protocol=2Exml b/openvpn-wire-protocol=2Exml
index 7762c9e=
=2E=2E874397b 100644
--- a/openvpn-wire-protocol=2Exml
+++ b/openvpn-wire-p=
rotocol=2Exml
@@ -2044,6 +2044,41 @@
           sender and complete loss of=
 the connectivity for that connection=2E  Implementations can opt to also k=
eep multiple
           previous epoch keys if they don't want to make this=
 trade-off=2E
         </t>
+        <t>
+          Holding pre-derived fut=
ure receive keys also interacts with the per-key decryption verification
+ =
         failure limit of 2^36 described in the AEAD cipher usage limits se=
ction above=2E Because the receiver
+          attempts to authenticate pac=
kets carrying any epoch in its future window K_i+1 through K_i+j, an
+     =
     attacker who knows or guesses the peer-id and key-id can flood a futur=
e epoch K_i+k with forged packets
+          before the remote peer ever st=
arts using it=2E Reaching 2^36 failed verifications requires
+          sub=
stantial bandwidth and is unlikely in practice, but if a future key hits th=
e hard limit
+          while still in the future window, the receiver will=
 refuse to decrypt legitimate packets once
+          the remote peer advan=
ces to that epoch, preventing promotion to K_i+k and stalling incoming
+   =
       traffic=2E
+        </t>
+        <t>
+          To prevent any key =
in the active receive window from silently reaching the hard failure limit,=
 an
+          implementation SHOULD track the combined verification failur=
es across the current receive key K_i and
+          all future receive key=
s K_i+1 through K_i+j, excluding the retiring key K_i-1 (which is never pro=
moted
+          and only enforces its own per-key hard limit)=2E Because t=
his aggregate count is always at least as
+          large as any individua=
l key's failure count, triggering rotation when it exceeds a soft threshold=
 at
+          or below half of the hard limit (for example, 2^35) ensures =
that no single key in the window reaches
+          the hard limit unnotice=
d=2E When the aggregate exceeds the soft threshold, the receiver SHOULD nud=
ge the
+          remote peer forward by advancing its own sending epoch to=
wards i+1 (if its sending epoch is not
+          already higher), as descr=
ibed above=2E Capping the target at i+1 prevents repeated failures from
+  =
        advancing the sending epoch multiple times before the remote peer r=
esponds=2E After each
+          receive-epoch promotion moves older keys o=
ut of the active window and removes their failures
+          from the aggr=
egate, the receiver re-evaluates the sum across the updated window and repe=
ats the
+          i+1 nudge until the failing keys have rotated out and th=
e aggregate no longer exceeds the
+          threshold=2E
+        </t>
+  =
      <t>
+          Because rotating the remote peer relies on the peer fo=
llowing higher received epochs and on outbound
+          packets or keepal=
ives carrying the new epoch, an individual current or future receive key ma=
y still
+          reach the hard failure limit in degenerate cases, such a=
s when the remote peer ignores higher received
+          epochs or no reve=
rse traffic is sent in time=2E If any current or future receive key exceeds=
 its hard
+          verification failure limit, the receiver SHOULD initia=
te a full data-channel key renegotiation to
+          restore connectivity=
=2E
+        </t>
       </section>
     <section title=3D"Data channel key=
 rotation">
       <t>

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c=
/openvpn-rfc/+/2515?usp=3Demail
To unsubscribe, or for help writing mail fi=
lters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Me=
ssageType: newchange
Gerrit-Project: openvpn-rfc
Gerrit-Branch: master
Gerr=
it-Change-Id: I0fcbcf594ca13cdbc9150d1f63b534660353e5ca
Gerrit-Change-Numbe=
r: 2515
Gerrit-PatchSet: 1
Gerrit-Owner: Ralf Lici <ralf@mandelbit=2Ecom>
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--/lUadR5vqKA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Ralf Lici has upl=
oaded this change for <strong>review</strong>=2E</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2515?usp=3Demail">View Change</a></p>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">epoch: aggregate verification failures across active and futu=
re keys<br><br>Because an epoch receiver attempts authentication against pr=
e-derived<br>future receive keys K_i+1 through K_i+j, an attacker who knows=
 (or<br>guesses) the peer-id and key-id can target a future epoch with forg=
ed<br>packets before the remote peer ever switches to it=2E If that future =
key<br>reaches the 2^36 decryption verification failure hard limit before<b=
r>promotion, legitimate traffic will stall once the remote peer advances<br=
>to it=2E<br><br>Recommend tracking combined verification failures across t=
he current and<br>future receive keys (excluding the retiring key) and nudg=
ing the remote<br>peer forward one epoch at a time (sending epoch i+1) when=
ever the<br>aggregate exceeds a soft threshold (for example 2^35), repeatin=
g after<br>each receive promotion until the failing keys rotate out=2E Note=
 full<br>data-channel renegotiation as the fallback if any active or future=
 key<br>still exceeds the hard limit=2E<br><br>Change-Id: I0fcbcf594ca13cdb=
c9150d1f63b534660353e5ca<br>Signed-off-by: Ralf Lici &lt;ralf@mandelbit=2Ec=
om&gt;<br>---<br>M openvpn-wire-protocol=2Exml<br>1 file changed, 35 insert=
ions(+), 0 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-fa=
mily: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2E=
openvpn=2Enet:29418/openvpn-rfc refs/changes/15/2515/1</pre><pre style=3D"f=
ont-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a=
/openvpn-wire-protocol=2Exml b/openvpn-wire-protocol=2Exml</span><br><span>=
index 7762c9e=2E=2E874397b 100644</span><br><span>--- a/openvpn-wire-protoc=
ol=2Exml</span><br><span>+++ b/openvpn-wire-protocol=2Exml</span><br><span>=
@@ -2044,6 +2044,41 @@</span><br><span>           sender and complete loss =
of the connectivity for that connection=2E  Implementations can opt to also=
 keep multiple</span><br><span>           previous epoch keys if they don&#=
39;t want to make this trade-off=2E</span><br><span>         &lt;/t&gt;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        &lt;t&gt;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+          Holding pre-der=
ived future receive keys also interacts with the per-key decryption verific=
ation</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          fail=
ure limit of 2^36 described in the AEAD cipher usage limits section above=
=2E Because the receiver</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+          attempts to authenticate packets carrying any epoch in its f=
uture window K_i+1 through K_i+j, an</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+          attacker who knows or guesses the peer-id and ke=
y-id can flood a future epoch K_i+k with forged packets</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+          before the remote peer ever s=
tarts using it=2E Reaching 2^36 failed verifications requires</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+          substantial bandwidth a=
nd is unlikely in practice, but if a future key hits the hard limit</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+          while still in th=
e future window, the receiver will refuse to decrypt legitimate packets onc=
e</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          the remo=
te peer advances to that epoch, preventing promotion to K_i+k and stalling =
incoming</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          t=
raffic=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &l=
t;/t&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        &lt=
;t&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          To =
prevent any key in the active receive window from silently reaching the har=
d failure limit, an</span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
          implementation SHOULD track the combined verification failures ac=
ross the current receive key K_i and</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+          all future receive keys K_i+1 through K_i+j, exc=
luding the retiring key K_i-1 (which is never promoted</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+          and only enforces its own per-=
key hard limit)=2E Because this aggregate count is always at least as</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+          large as any in=
dividual key&#39;s failure count, triggering rotation when it exceeds a sof=
t threshold at</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
     or below half of the hard limit (for example, 2^35) ensures that no si=
ngle key in the window reaches</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+          the hard limit unnoticed=2E When the aggregate exceeds=
 the soft threshold, the receiver SHOULD nudge the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+          remote peer forward by advancing i=
ts own sending epoch towards i+1 (if its sending epoch is not</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+          already higher), as des=
cribed above=2E Capping the target at i+1 prevents repeated failures from</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+          advancing t=
he sending epoch multiple times before the remote peer responds=2E After ea=
ch</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          receive=
-epoch promotion moves older keys out of the active window and removes thei=
r failures</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
 from the aggregate, the receiver re-evaluates the sum across the updated w=
indow and repeats the</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+          i+1 nudge until the failing keys have rotated out and the aggre=
gate no longer exceeds the</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+          threshold=2E</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+        &lt;/t&gt;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        &lt;t&gt;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+          Because rotating the remote peer relies on the peer follow=
ing higher received epochs and on outbound</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+          packets or keepalives carrying the new epo=
ch, an individual current or future receive key may still</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+          reach the hard failure limi=
t in degenerate cases, such as when the remote peer ignores higher received=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+          epochs or=
 no reverse traffic is sent in time=2E If any current or future receive key=
 exceeds its hard</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
        verification failure limit, the receiver SHOULD initiate a full dat=
a-channel key renegotiation to</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+          restore connectivity=2E</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+        &lt;/t&gt;</span><br><span>       &lt;/sec=
tion&gt;</span><br><span>     &lt;section title=3D&quot;Data channel key ro=
tation&quot;&gt;</span><br><span>       &lt;t&gt;</span><br></pre><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2515?usp=
=3Demail">change 2515</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn-rfc/+/2515?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchang=
e </div>
<div style=3D"display:none"> Gerrit-Project: openvpn-rfc </div>
<d=
iv style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Id: I0fcbcf594ca13cdbc9150d1f63b534660353e5ca </div=
>
<div style=3D"display:none"> Gerrit-Change-Number: 2515 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--/lUadR5vqKA=--


--===============8377079553139976039==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8377079553139976039==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8377079553139976039==--

