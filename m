Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBC6606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mGvwsRfg;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BucyLV3K;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Uf5680Qq;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dJvFEMQi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=TgP9Sd+azB2qMQmakcM/6jSR9W+O6Bgu7TsyoQLnWSc=; b=mGvwsRfgit2Sxxp9KWxlON03E0
	2n5qf8h0M1xju7ZhcPKf6dQYSk6fuTkx80sTDhv1If7DZEaxO6wGNl2MZ5wP4RzYrZuawD3ZPVHYt
	JPDOE8mRKZSikDFN0Mj2f8xnY2DCkPuRDOtKFCwGWA4qK01ba9NzmSKhpSLlly19MRIc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1Bm-000000003D7-3vox;
	Mon, 30 Nov 2026 13:13:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1Bl-000000003Cx-2rhq
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:13:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TkIh0dZ+v+29U0hcsBU6/h4OC6hLJ2mS9KR9VP48vYY=; b=BucyLV3KiEPLrkHW513hf0xnn9
 98zv+DXxaKJ8unAp7UjYWelRatP0hIv9IdoFORymRloJ4OsO2NH3IbxEGskMhlzRrTjlw8LXPdz3Q
 VNJbHQuaOxsCDPWv51QKHU8FHT11hNVrh01t/sOHAm/esiw8qN35kZ2LSzPf1IzqfxtI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TkIh0dZ+v+29U0hcsBU6/h4OC6hLJ2mS9KR9VP48vYY=; b=Uf5680Qq1xr4RbJq3m9AGin/Mp
 AF3sb1KBAiqTW1+ABitkxSLeqndp37CqMNvabUXnQFy0V5vk3Mfeyn0osedpg7YWrLkpKZAOXz3fH
 MXiXzsSXopsRQUW93tYGgOPwW3aGH+SrhT2JsrFmpMpdrRfIZ5Ooi4pP4Tt7tkW35JFY=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1Bi-000000003pY-3Q9n for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:13:01 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a2f4ca0dcfso6080907f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796044372; x=1796649172; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TkIh0dZ+v+29U0hcsBU6/h4OC6hLJ2mS9KR9VP48vYY=;
 b=dJvFEMQipkpJB/TayehkQAEUtZ6Nx+XBDXcURjYwMRPSNhCdziUrxqXr5ifxtclB8C
 PjE7jFnFuSUWPLbV2kuvVNU7m+QfE5hzM0/lQEilrrS/KEN9Vl/3ejV2H2bfITMMgphX
 rwg4wQ7/BRGmXP1JD2p65oznTPxGGE+w0pANbcXjgFTVPlK1MPBL6RfE6CHPDjyfrS1P
 JaZXLIQMUV+dzAeh5hA00qLPBEVPBQ+KzvTkfxYFZjEI2+gaIxA/CUsg18g0LeJtslxN
 xLLSAt8cAE3uNFZ0S92/ryPyOsthURM3DMl5MgI/AfqVLDXDkMEGw7nYCRzVL0Njma/k
 mvjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044372; x=1796649172;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TkIh0dZ+v+29U0hcsBU6/h4OC6hLJ2mS9KR9VP48vYY=;
 b=udWWRn7RJQzxGJSJPWFrpki9xIB2S99M/Ij+kpY3h+xkDZbIqriHI27uQY1NzP/43m
 PfW/MQ0FdS/LpjIE4MDxaKKRPvBFupxvWDez9QA0b57+i4bSX08CDKpDVHrZEvbeSVxQ
 T0l/kue4eypOSeBrgr1Ux8MPtY+UMES8CWOeclkecIximp5ttlHg7Qn1eTDducb/5bap
 8oYZ/p9jkTssftyBqlf3Wqife1vIXHSJdrIyzuFh3wOLntFK216NFpfj2uEped7bGEmc
 H761Y+QDSBHrA+2ko/5+Z8IhPZaqXfvpYhNYp69GAneJrfGDu3RSp4gzeRTl7iKNf3/o
 lLoA==
X-Gm-Message-State: APuU4Z+Ylg5OCq9U7rG1Qc/x8AqBu+yG34rFl5tvY5IMrQg4vjYVWCoj
 MLjcIxlel8MgtmobMEleJXUIzju2KTkt11yUprXR8LDzn/ISROBH/xaUYl6YNEGJ7TtKlnUS1cm
 9c9D9VhsQkcwnDP16YN34itg4b9Q/Y71qr7eQh5bXosSpdu3Ka44vvN03sFyRi0DVi4F9wXvt8D
 7ZBBYyiQ==
X-Gm-Gg: AZFdTZeNYSzlaglRQEeMtFYZfuqyZ+7lb0v/mdqkzDbXDGADFstEUcOPX6Ld0HB/H5a
 HyVMnNlz8uFMrxRu6rRDCIe6h/B84rAZyh//ZE7hGJaIMHDnbosEMe84qtYlmQz/7ZyzSMyfR0l
 Ad1XUsst3LhevYS71OTAAYFwbl4MBvxpU8HzGpnsKvoj0xDj92ecYmX9vQWMr1VM36FyMcvP8xL
 QnLxyHpuS8Pqxs2yLrICDq4SWS5uWLG3IsHfi536PV5voqxN1oYWqeRnux9h4Rv7N2ywJQymc6a
 WZwQdmnudVdKkjIkCQsgJpM+FUsp4mTwKqFpyt9P5xHsACZMmXYG7p8ERFwvERz6JY5Ai3ItSFp
 NuEQw3Jd6B5YWd8pmKzSrQIhmFjpNZfhrkeopPW1UnRUGCEfv5lujVGOCMnzjmPWPDxXki7YC7H
 RdKpXd3k7GpXQxty/t3aByuYWwNXo5cGNnfvSJrfOfmPYmx1Hvxx4EZ2OqIuDYpal4qaIEyqrte
 mhLbn4iEuTa45x5YZ+xrfkPGoTUaIyNbrmeedZ1HvfjLXItXEH6TIPSc9dzr7uxpjb8nj+we01P
 euJK9+O5GzTT4trN2NpeURRLHQoFmukSL1GVm1n34JU3aM+Hu8/CyOZcQ/XMEgO2SlobkZ0Q+Cq
 6WJ2hyRZmCh93GXbhIKSVBt6cOzgBOvYx/YMAexWvza2pMDSG56sSVf9YbO/GrbdQZyqtxIOtZy
 CgBmEiPwIOcR2+WMiMZb0NDnmf9T/fhxTk6lF3
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4abaab6344bmr65401172f8f.2.1796044371936; 
 Mon, 30 Nov 2026 05:12:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bc8ce06sm61687115f8f.47.2026.11.30.05.12.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:12:51 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:12:51 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
X-Gerrit-Change-Number: 2377
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2377?usp=email>
X-Gerrit-Commit: 49f40bd03f6ff97e44780efdd9f363d41406d145
References: <gerrit.1796044369000.I8d424804372707a23fdc6fe77163cffabf72ea00@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQ0MzY5MDAwLkk4ZDQyNDgwNDM3MjcwN2EyM2ZkYzZmZTc3MTYzY2ZmYWJmNzJlYTAwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <65ff5ebe56d529516ad17e753ef883d0401abd9d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1Bi-000000003pY-3Q9n
Subject: [Openvpn-devel] [S] Change in openvpn[master]: multi: don't let
 compression corrupt queued broadcast packets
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
Content-Type: multipart/mixed; boundary="===============6421151457104766595=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6421151457104766595==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="FJt3ps408UU="; charset=UTF-8

--FJt3ps408UU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2377?usp=3Demail

to review the following change=2E
=


Change subject: multi: don't let compression corrupt queued broadcast pac=
kets
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

multi: =
don't let compression corrupt queued broadcast packets

A broadcast or mult=
icast packet is queued once and shared by all
recipients=2E With compress, =
compress stub or compress lz4 the byte swap
framing rewrites the packet in =
place, so every recipient after the
first got it with its first byte replac=
ed by 0xFB=2E In TAP mode this
broke ARP and DHCP broadcasts for all client=
s but one=2E In TUN mode the
client's kernel rejected the packet, logged as=
 "write to TUN/TAP:
Invalid argument"=2E

When the recipient uses the byte =
swap, copy a buffer that is still
queued for other recipients before handin=
g it to encrypt_sign()=2E

GitHub: closes OpenVPN/openvpn#461
Change-Id: I8=
d424804372707a23fdc6fe77163cffabf72ea00
Signed-off-by: Razvan Cojocaru <raz=
vanc@mailbox=2Eorg>
---
M src/openvpn/multi=2Ec
1 file changed, 14 insertio=
ns(+), 0 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/open=
vpn refs/changes/77/2377/1

diff --git a/src/openvpn/multi=2Ec b/src/openvp=
n/multi=2Ec
index 900b5a3=2E=2Ea71a484 100644
--- a/src/openvpn/multi=2Ec
+=
++ b/src/openvpn/multi=2Ec
@@ -3757,6 +3757,20 @@
     {
         unsigned =
int pip_flags =3D PIPV4_PASSTOS | PIPV6_ICMP_NOHOST_SERVER;
 
+#ifdef USE_C=
OMP
+        /* the compression byte swap changes the packet in place, so
+=
         * don't let it touch a buffer that other recipients still have
+  =
       * queued */
+        const struct compress_context *comp =3D item=2E=
instance->context=2Ec2=2Ecomp_context;
+        if (item=2Ebuffer->refcount=
 > 1 && comp && (comp->flags & COMP_F_SWAP))
+        {
+            struct=
 mbuf_buffer *mb =3D mbuf_alloc_buf(&item=2Ebuffer->buf);
+            mb->=
flags =3D item=2Ebuffer->flags;
+            mbuf_free_buf(item=2Ebuffer);
=
+            item=2Ebuffer =3D mb;
+        }
+#endif
+
         set_prefix=
(item=2Einstance);
         item=2Einstance->context=2Ec2=2Ebuf =3D item=2E=
buffer->buf;
         if (item=2Ebuffer->flags

-- 
To view, visit https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail
To unsubscribe, or for =
help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: I8d424804372707a23fdc6fe77163cffabf72ea00
Ger=
rit-Change-Number: 2377
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Ene=
t>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--FJt3ps408UU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">multi: don&#39;t let compression corrupt queued broadca=
st packets<br><br>A broadcast or multicast packet is queued once and shared=
 by all<br>recipients=2E With compress, compress stub or compress lz4 the b=
yte swap<br>framing rewrites the packet in place, so every recipient after =
the<br>first got it with its first byte replaced by 0xFB=2E In TAP mode thi=
s<br>broke ARP and DHCP broadcasts for all clients but one=2E In TUN mode t=
he<br>client&#39;s kernel rejected the packet, logged as &quot;write to TUN=
/TAP:<br>Invalid argument&quot;=2E<br><br>When the recipient uses the byte =
swap, copy a buffer that is still<br>queued for other recipients before han=
ding it to encrypt_sign()=2E<br><br>GitHub: closes OpenVPN/openvpn#461<br>C=
hange-Id: I8d424804372707a23fdc6fe77163cffabf72ea00<br>Signed-off-by: Razva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/multi=2Ec<=
br>1 file changed, 14 insertions(+), 0 deletions(-)<br><br></pre><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/77/237=
7/1</pre><pre style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;"><span>diff --git a/src/openvpn/multi=2Ec b/src/openvpn/multi=2Ec</spa=
n><br><span>index 900b5a3=2E=2Ea71a484 100644</span><br><span>--- a/src/ope=
nvpn/multi=2Ec</span><br><span>+++ b/src/openvpn/multi=2Ec</span><br><span>=
@@ -3757,6 +3757,20 @@</span><br><span>     {</span><br><span>         unsi=
gned int pip_flags =3D PIPV4_PASSTOS | PIPV6_ICMP_NOHOST_SERVER;</span><br>=
<span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+#ifdef USE_C=
OMP</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* the c=
ompression byte swap changes the packet in place, so</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+         * don&#39;t let it touch a buffe=
r that other recipients still have</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+         * queued */</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+        const struct compress_context *comp =3D item=2Einst=
ance-&gt;context=2Ec2=2Ecomp_context;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        if (item=2Ebuffer-&gt;refcount &gt; 1 &amp;&amp; =
comp &amp;&amp; (comp-&gt;flags &amp; COMP_F_SWAP))</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            struct mbuf_buffer *mb =3D mbuf_alloc_b=
uf(&amp;item=2Ebuffer-&gt;buf);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+            mb-&gt;flags =3D item=2Ebuffer-&gt;flags;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+            mbuf_free_buf(ite=
m=2Ebuffer);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     item=2Ebuffer =3D mb;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#en=
dif</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span=
>         set_prefix(item=2Einstance);</span><br><span>         item=2Einst=
ance-&gt;context=2Ec2=2Ebuf =3D item=2Ebuffer-&gt;buf;</span><br><span>    =
     if (item=2Ebuffer-&gt;flags</span><br></pre><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Demail">change 237=
7</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2377?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: newchange </div>
<div style=3D"d=
isplay:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> G=
errit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: =
I8d424804372707a23fdc6fe77163cffabf72ea00 </div>
<div style=3D"display:none=
"> Gerrit-Change-Number: 2377 </div>
<div style=3D"display:none"> Gerrit-Pa=
tchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--FJt3ps408UU=--


--===============6421151457104766595==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6421151457104766595==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6421151457104766595==--

