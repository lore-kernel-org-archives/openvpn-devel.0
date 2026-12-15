Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93787606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HBILrALl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=A+Gpqym2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=R1qFqHFg;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GBAwpc36
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=0Vh/165g0tI6MpykF3ptwvv8Xl5hHGNqci1HMG7r4Hg=; b=HBILrALlN5KB+QoAbeH316m1oG
	iEyRpYhPbXbj9kUCOErrbog5H68WImQW33jTR7WkakJv051U5lJpx6mPnmKHQ5zpz6TvpjhM27W2a
	2/2mpD1Xue1Sz3ucjz38vTDXOpSyNxZF7SatsnBN5E6WQjr9Pa4zQn4ai6h56TUOy5LQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdUqU-0000000080M-0NE0;
	Tue, 15 Dec 2026 15:53:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdUqF-00000000807-49Nv
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 15:53:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vLfrHnLMTrjx+RHrZ1j+dMXT6ut+X2NxmkYiyR90p6M=; b=A+Gpqym2/iFWWiL1uNrI8egql5
 di60mCXvHlZYDbvINBoKVpq4B9wVLlzSskWrdo9snO8fUfpK9PlY2tT2ReGNdUCvDCwizFLTcTFxg
 jMe46xB0UvZdrSmeaf1fNmnrxRTT68SNTx8PzE+/1UD6XlzCV7xfo1PB88b+iA5/yZXg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vLfrHnLMTrjx+RHrZ1j+dMXT6ut+X2NxmkYiyR90p6M=; b=R1qFqHFgoPXYTyrJxZ+s+0Zxj7
 O4EztQIFE6EwBsGW8OhIJql6DC8iq15BunE6LMx87LwHXADfefPe35AQLJqjpxeQiZpyFoRWvXTXs
 QrVw9vOnhTKPZkZ1jti7hoFLJ4Zcp2bRZVGXrGMAnAp47jRuDyEV/fiylHd55jXNkqtI=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdUqE-000000004ze-3BH0 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 15:53:27 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so626565f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 07:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797350000; x=1797954800; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vLfrHnLMTrjx+RHrZ1j+dMXT6ut+X2NxmkYiyR90p6M=;
 b=GBAwpc36RbrV+eYnqdyJDu1a1+0iyVGzC+i763OyP29hLCQqBnr/yHQbMiQcQB1oiT
 TL4L0kjOghGaDlqazL8wHhsGyIzn+Xial7sb20WOJ6+KJj/tQkvgtfARBGKyYWkfyayx
 0OPok2I0yH7LDPeulyUbWCx70PPkFXZVNzo/LPPFizht/fTiScPWR5HWLKXAVAzeUxfc
 Zg72ngLDrGiD2/MrpYQ9MKRxjXbgOjznLGtCeBStbqYGe80INsyrNB8GvczOJ4wdnbcs
 JI9Cb+8KNZ8I5GTu+Q8hN6qsGjeBIsfypICPJfSrQfyDGSmj/bXWklf3Rxm6jclQwSdF
 PzWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350000; x=1797954800;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vLfrHnLMTrjx+RHrZ1j+dMXT6ut+X2NxmkYiyR90p6M=;
 b=PxScBk87YSfzZ6FPp15235c9Jz9re5gOTUCI6C71gjJ9li8eLF5wrrBUrjnacPx8FI
 mobucclT5vBu0l9fSwLnQ2boZy+OtXXMJTCuCOrqcEA2Bvo6LVMhfeQ6h8fYNcLzQ4GB
 sZsHMy19I42YMlfNE6PMgfTIUAUvEljMnXt0QqYqpfMcs317Fn/VTkzj9ZMrGzdBby1k
 1H0vpZvNWa0WOhqCeUQYN9DdYYWkvGto2HuoEGKEoMepUKV33/milnSnbXGmP3cEm2yx
 hGPcP09S4doXl4wNSlUpWwJmWdNKWWWJK3BCNRzuJ3kE7EBSViyWKF1hjo8B9Tuwqwl8
 TnEA==
X-Gm-Message-State: AB4q+uHuLNk+X5jnlLZEVmELjxcNVwVXf6Q1fxdrO+xR8rOgetEuoE14
 IANRaVbq5UxRXtPRJNe5uta4fkLsuY+S9C89zdOPruKOPa7hORFjDcCze179Y1F4rhX25eVbpiE
 4OrFdlH8xuPzfhNgV9xQWvB+IN8xBvady0SsPoTUEtWG5TQrrNMuC8nbIFNavLZ2WZfn114kWZO
 HgvL6RVg==
X-Gm-Gg: AZFdTZfTrNhwRoyLzPhBCrwG4Wgs5H8xJubpjjz1xbygVn0obN4Kq222xW+MBxursU/
 sUiN+BLUZsTlY/oh03PdF7zuTZZ1a97lOtkh1xFfY3gAoXAg2j98fAaAQfFbVHmn2q3n/TSiMLu
 LQxoHvgpbpWDib3Z1ouzzZfMHx8RxjldqEOPlpfsMRzjQNQJvgU2gTCr/lYRa6RyAfZCQg9e0VN
 G3MIHawAQfniXIPGVmV1G4gWaIgNVaD/D5k2bYlrv4ukgZDY4s/TFREfNv/JlHNxC0Ns/8YEjHH
 rUIjPHw8ovYIi+c7+UjbGvui7uxp+tthaUpk5vtG/T/eZE/XJIrLWlk0SMt2ypT94R3ezv93L/g
 T9OkewumoqAz4JsfI8MV0Hk5MFfUWMUWC284Jc2hNUVkig9Jwa6OPmOtmaEsp8swFeOBDwEQ+CR
 M8pM4mUQKs+3VfZs2Gykfsh+BmOoIBPc8BnqfsoStBCz79KTy+4pQ84J34KDf0bWh6EvyzcWGh7
 mIZx5DzXHdm8ZWhrVMhxesFwOe30voqBmeOQcSdJ/5GAPv+YopB3jWwsDiyL+n1f3+fDylRdTz4
 lowCWwQLrGKwEIP6Rcl0Ss332m1DXSqKgaLq9Uw7PfGiTjhwY6jJ31tOLSByzHcuztyFDOidiN4
 UhnMMeXJLITmRSTbT5MVM5raOrynaysxYKjJOozoF011WGrB3zg6B3dbkwtH5cDdFsZ5rEgH0ft
 Ao1UVNhDbIjDtZ6SJX+m7dB37Z1hYIWC9K6NUyEQ==
X-Received: by 2002:a5d:59ca:0:b0:4a6:c3f:9d0e with SMTP id
 ffacd0b85a97d-4e9257de8c5mr3891445f8f.44.1797349999963; 
 Tue, 15 Dec 2026 07:53:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc6b55sm4253033f8f.37.2026.12.15.07.53.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:53:19 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 15:53:18 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f
X-Gerrit-Change-Number: 2431
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2431?usp=email>
X-Gerrit-Commit: 8cc0dbd1cf3c14d56886e00586a3518ef93fa317
References: <gerrit.1797349997000.I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzQ5OTk3MDAwLkk2MGJiOTY3M2I2M2EzNjcxNWFkM2NjM2Q1ZWMwYzNlNmU3ZjI5NDdmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <68894d32a7697a82b9f08f86548a62439fad1360-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdUqE-000000004ze-3BH0
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Require TLS-Exporter
 support when using epoch keys
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Max Fillinger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0006560615902302802=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0006560615902302802==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3Q/9Z6hZtiM="; charset=UTF-8

--3Q/9Z6hZtiM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2431?usp=3Demail

to review the following change=2E
=


Change subject: Require TLS-Exporter support when using epoch keys
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Require TLS-Exporte=
r support when using epoch keys

All OpenVPN versions that support epoch ke=
ys also support TLS-Exporter=2E
By requiring all clients (including third-p=
arty ones) to support
TLS-Exporter if they want to use epoch keys, we can e=
nsure that there
are fewer possible configurations and therefore less room =
for mistakes=2E

With the Mbed TLS backend, there is no support for the old=
 key
derivation function anymore, so we refuse all clients that don't
suppo=
rt TLS-Exporter=2E

Change-Id: I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f
Si=
gned-off-by: Max Fillinger <maximilian=2Efillinger@sentyron=2Ecom>
---
M sr=
c/openvpn/multi=2Ec
1 file changed, 19 insertions(+), 0 deletions(-)



  g=
it pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/31/2431/1

=
diff --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec
index e083f639=
=2E=2E4c188d2 100644
--- a/src/openvpn/multi=2Ec
+++ b/src/openvpn/multi=2E=
c
@@ -1831,6 +1831,25 @@
                                           "suppor=
ts this feature (OpenVPN 2=2E6=2E0+)=2E");
         return false;
     }
+ =
   else if (proto & IV_PROTO_DATA_EPOCH)
+    {
+        msg(M_INFO, "PUSH:=
 client does not support TLS Keying Material Exporters and epoch keys are e=
nabled=2E");
+        auth_set_client_reason(tls_multi, "Epoch keys can onl=
y be enabled on clients that support "
+                                   =
       "Keying Material Exporters (RFC 5705)=2E Upgrade to a "
+           =
                               "client that supports this feature (OpenVPN =
2=2E6=2E0+)=2E");
+        return false;
+    }
+#if ENABLE_CRYPTO_MBEDTLS
=
+    else
+    {
+        msg(M_INFO, "PUSH: client does not support TLS Ke=
ying Material Exporters=2E");
+        auth_set_client_reason(tls_multi, "T=
he Mbed TLS backends requires clients to support "
+                       =
                   "Keying Material Exporters (RFC 5705)=2E Upgrade to a "
=
+                                          "client that supports this featu=
re (OpenVPN 2=2E6=2E0+)=2E");
+        return false;
+    }
+#endif /* ENAB=
LE_CRYPTO_MBEDTLS */
+
     if (proto & IV_PROTO_DYN_TLS_CRYPT)
     {
    =
     o->imported_protocol_flags |=3D CO_USE_DYNAMIC_TLS_CRYPT;

-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I60bb9673b63a36715ad3cc3d5e=
c0c3e6e7f2947f
Gerrit-Change-Number: 2431
Gerrit-PatchSet: 1
Gerrit-Owner: =
Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esou=
rceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=


--3Q/9Z6hZtiM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Max Fillinger would like Arne=
 Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Require TLS-Exporter support when using epoch keys<br><br>All =
OpenVPN versions that support epoch keys also support TLS-Exporter=2E<br>By=
 requiring all clients (including third-party ones) to support<br>TLS-Expor=
ter if they want to use epoch keys, we can ensure that there<br>are fewer p=
ossible configurations and therefore less room for mistakes=2E<br><br>With =
the Mbed TLS backend, there is no support for the old key<br>derivation fun=
ction anymore, so we refuse all clients that don&#39;t<br>support TLS-Expor=
ter=2E<br><br>Change-Id: I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f<br>Signe=
d-off-by: Max Fillinger &lt;maximilian=2Efillinger@sentyron=2Ecom&gt;<br>--=
-<br>M src/openvpn/multi=2Ec<br>1 file changed, 19 insertions(+), 0 deletio=
ns(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,mo=
nospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2941=
8/openvpn refs/changes/31/2431/1</pre><pre style=3D"font-family: monospace,=
monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/multi=2Ec=
 b/src/openvpn/multi=2Ec</span><br><span>index e083f639=2E=2E4c188d2 100644=
</span><br><span>--- a/src/openvpn/multi=2Ec</span><br><span>+++ b/src/open=
vpn/multi=2Ec</span><br><span>@@ -1831,6 +1831,25 @@</span><br><span>      =
                                     &quot;supports this feature (OpenVPN 2=
=2E6=2E0+)=2E&quot;);</span><br><span>         return false;</span><br><spa=
n>     }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    else if=
 (proto &amp; IV_PROTO_DATA_EPOCH)</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        msg(M_INFO, &quot;PUSH: client does not support TLS Keying Materia=
l Exporters and epoch keys are enabled=2E&quot;);</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        auth_set_client_reason(tls_multi, &qu=
ot;Epoch keys can only be enabled on clients that support &quot;</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+                              =
            &quot;Keying Material Exporters (RFC 5705)=2E Upgrade to a &quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
                         &quot;client that supports this feature (OpenVPN 2=
=2E6=2E0+)=2E&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        return false;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#if ENABLE=
_CRYPTO_MBEDTLS</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
else</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_INFO, &quot;PUS=
H: client does not support TLS Keying Material Exporters=2E&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        auth_set_client_rea=
son(tls_multi, &quot;The Mbed TLS backends requires clients to support &quo=
t;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+                 =
                         &quot;Keying Material Exporters (RFC 5705)=2E Upgr=
ade to a &quot;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
                                      &quot;client that supports this featu=
re (OpenVPN 2=2E6=2E0+)=2E&quot;);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+        return false;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+#endif /* ENABLE_CRYPTO_MBEDTLS */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+</span><br><span>     if (proto &amp; IV_PROTO_DYN_TLS_CR=
YPT)</span><br><span>     {</span><br><span>         o-&gt;imported_protoco=
l_flags |=3D CO_USE_DYNAMIC_TLS_CRYPT;</span><br></pre><p>To view, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431?usp=3Demail">chang=
e 2431</a>=2E To unsubscribe, or for help writing mail filters, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E<=
/p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemsc=
ope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link i=
temprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2431?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: I60bb9673b63a36715ad3cc3d5ec0c3e6e7f2947f </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2431 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Max Fillin=
ger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--3Q/9Z6hZtiM=--


--===============0006560615902302802==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0006560615902302802==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0006560615902302802==--

