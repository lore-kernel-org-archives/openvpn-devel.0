Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9276606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=l7gweADV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BXNqBcZT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fqoTaZWU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QKR9MsND
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=Y77dLNm2hhYCNbgqqgfwBujs0gsObx8s/7hyQwMJvK0=; b=l7gweADVGAc1bZFpoAEvZkhnc5
	bEzaAutPlO0+rHVrZrsTg/UOCMfN+kasbn3E8UVzaQSIDw43+EU6th6/ZbNvnZVB8DQlyn/+Mda1j
	1Il4IgEj/fEIzqB+ouMLvLH0e3S4a/3ZueSh6l06uEZjWWkRTnZQ7/UgMulqfYAcgXkM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbQUV-000000006fd-0Q6x;
	Wed, 09 Dec 2026 22:50:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbQUT-000000006fX-3zDI
 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:50:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I/KdLhFHf/u1iY9RxQ7q7KCNO6f4dhpsO8Ztxvk5Oqg=; b=BXNqBcZTooM6TiRBAfWyLWUO+u
 3IplekGq0yUob1xsyxAH/HfbMUAnA6C2dRgNVc12ZYYD2OGXMGsapUFlxY83vYVmTXbNWRPTtXHEM
 lHTWcm7njp1IOdPehBW/3UytTE9T17+XEKUrgyM4fDRDh6oaqJmmQqGTlV8hpssw5Flo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I/KdLhFHf/u1iY9RxQ7q7KCNO6f4dhpsO8Ztxvk5Oqg=; b=fqoTaZWUYMHryGz+2n0PHlxKKj
 tVROmoNYHAAJsYycxD9Y6Mu1mMPym7fBTaWuqCx55yJNYeLZPhsnkRzYM5prxqFZZsBM/xU0SnY4h
 QKyxUEWJFHjJ62+agg/756s+/sRzmwFkHGN1uuOj7x46IJtg80eWKaRdDahkgHa4OXz8=;
Received: from mail-wr1-f49.google.com ([209.85.221.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbQUS-000000008Qq-3Gl1 for openvpn-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 22:50:25 +0000
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso21666f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 14:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796856618; x=1797461418; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=I/KdLhFHf/u1iY9RxQ7q7KCNO6f4dhpsO8Ztxvk5Oqg=;
 b=QKR9MsNDqgAsaDQ7aly7bMVvPcgdxWqqlmtIeE97nUenzmJLlsrYl+Awz6SEVAZNMH
 6If8LDS/v7OaEAI38jY7GaBqyGAnymPYejY5iLl70k84ImDkRYzv2L855U0QgMcr8MER
 nCv/+/OgFMrQl0PxjbymLY+nYSsvGfTxWL+JumU5fq80zKAz69GKMRDJzP50fqffWfxK
 PnW9MncfcdMclJDF6zljsj4AQbTMy8trSLvSwAa+fEByvPQ0BdGY/8PL3XYdnjNWmJXU
 fKblLQaOzg1UYjDrArf7n/K0mVpMs4WMx1At6OOjmpNuuq6QMYAAQ+wiqsF87Bzz2VjC
 Y4OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796856618; x=1797461418;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=I/KdLhFHf/u1iY9RxQ7q7KCNO6f4dhpsO8Ztxvk5Oqg=;
 b=QSNIU/e5wv08JJ70OdO6tAOoGExFrDIMsSifFpYoCKCxLNYliQ53M8dBDCCmbv6O9S
 upbD4bwayoK6ixBd5dlnAxh/cnanXkwgsGOLPYy3v3v53IrY0ZChBuMnt8Yxva1mQKqa
 SxJVJ3dCxD52HIYNvgtYaPRB5wxpiT4AownoAL+QE7jajFFS/RHZ0mYQXroq16lLAUtY
 fV65awJYrcIs9iR6WrDgBvCVRpM2WpeTck6WI//j4BbbAORps+L0sYmCeAPsiQPyThqY
 597diIqdEdNV2/DudyYfthmkgvtOtjUtyfmxBBvtEs3S8rWIjk7z7FJtIoLafyaaGVIG
 bWXw==
X-Gm-Message-State: AB4q+uGFcHDv0d9OGreCzFO6aW9Bjkzm66+tH0UQcS3DSKVq+QlalqhX
 oSh507fPdGV/zEGOnpE46udLMnUl258WRPFEkDNoBSJoUnnCClXL3eN1fHzpxmiY3EDzZBmdelw
 iyn0ea9J3rJr8Y03nQ8/BLyKOF4JO7tU74S42d28xRTMrbII714MH0rr7XjSopl5cOjMO8txxmj
 l0YrWYIQ==
X-Gm-Gg: AZFdTZfhFxegaoBxFuKx1x/zOf2HZSZhJlwU9gsKwm0tTnyrr4hX2czlFnZ8JSVKiYn
 5IyPnYdfCxkb3P1Z30MaeSpgLfNE2GGrl1oMJjGuJ9gARscmk9IIPBSewyvV3bVbsHUB8k31MZV
 i2aB1YYatbTXDCWmOYMKFgMsWlhTkEBcsgx7T1rKVydSGeOfnLOVqjFehnhPxGtmrJgwP2FGe/w
 JSF0NBSONGDCPLKtB7bznSeOLwDOk0A5n2CY6r+92hvWmYOiSx+dwPC/YXOMJfTnTNam77HspWw
 LQGJVCfi9IkD+h/OdtO+oLV+MGgxhIKDq3Kman/6hABwYCNwfFp0y/ZfJCm3YBO0qjGA9GAaNsT
 hZuOl9lDpx2iGsW7T3Ln8B/emYBu+HzIjFFEZI8dbd5nSAnJMvL7NlMjeWtNlOYyLx9KAsVy8h/
 CaeBXxl2aJYzSCwfvk0y2KCp/AzYUTEb5DftEKRnea1JYTKKs0MQ58tjn8DsdGN/esNXkb5ul/b
 XoX/JAyAguW+LQdv2VSiIWtNV55ivOiTMp5raGoGZx2t4LVDPWqX4Z4GX7wHo9YgQ79B7pCyHRA
 DvdnzUPunUMkYIyLGH3y5hpOQBsL7n8oM+ACLTErBey7MytO2oHtIxa9KIAUcqpuIsJlBYfWcL+
 G3x8SMiNt8VkeJ2ZEMYQq27bNPPynVCrO+9RU8R0ZR0mWPoUX3WBjV3kfDBkIxXk5/Ep/ZkVB/U
 UQlM+NnZHM/o5CLw==
X-Received: by 2002:a05:6000:61b:b0:491:fd47:5e02 with SMTP id
 ffacd0b85a97d-4e04888dfd5mr7391154f8f.22.1796856617969; 
 Wed, 09 Dec 2026 14:50:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5af2sm7098665f8f.18.2026.12.09.14.50.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 14:50:17 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 9 Dec 2026 22:50:17 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f985017f907db43e92fd567b6afe54517be848f9-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbQUS-000000008Qq-3Gl1
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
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
Content-Type: multipart/mixed; boundary="===============8311718294130363510=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8311718294130363510==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mE0LpHMz50M="; charset=UTF-8

--mE0LpHMz50M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2416?usp=3Demail

to review the following change=2E
=


Change subject: Check sscanf return values for remote-cert-ku
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

Check sscanf return va=
lues for remote-cert-ku

If an invalid remote-cert-ku was specified in the =
configuration, it
could lead to OpenVPN silently ignoring the option and ac=
cepting
remote certificates with any (or no) key usage bits=2E Check the ss=
cnaf
return value and exit with an error message if a remote-cert-ku in the=

configuration could not be parsed=2E

Change-Id: Ia780b2e1d33d72fe2ff38bca=
6561198d29c8f53d
Signed-off-by: Max Fillinger <max@max-fillinger=2Enet>
---=

M src/openvpn/options=2Ec
1 file changed, 7 insertions(+), 1 deletion(-)

=


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/16/241=
6/1

diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec
index f=
3abd59=2E=2Ee181019 100644
--- a/src/openvpn/options=2Ec
+++ b/src/openvpn/=
options=2Ec
@@ -7398,7 +7398,13 @@
         size_t j;
         for (j =3D 1=
; j < MAX_PARMS && p[j] !=3D NULL; ++j)
         {
-            sscanf(p[j]=
, "%x", &(options->remote_cert_ku[j - 1]));
+            int ret =3D sscanf=
(p[j], "%x", &(options->remote_cert_ku[j - 1]));
+            /* ret is the=
 number of succesfully parsed values, so it should be
+             * exact=
ly 1=2E */
+            if (ret !=3D 1 || options->remote_cert_ku[j - 1] > =
255)
+            {
+                msg(M_FATAL, "Invalid remote-cert-ku: =
\"%s\"", p[j]);
+            }
         }
         if (j =3D=3D 1)
        =
 {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newchange
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1d33d=
72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet: 1
=
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>

--mE0LpHMz50M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Max Fillinger would like Arne=
 Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Change</a></p><=
pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;">Check sscanf return values for remote-cert-ku<br><br>If an inv=
alid remote-cert-ku was specified in the configuration, it<br>could lead to=
 OpenVPN silently ignoring the option and accepting<br>remote certificates =
with any (or no) key usage bits=2E Check the sscnaf<br>return value and exi=
t with an error message if a remote-cert-ku in the<br>configuration could n=
ot be parsed=2E<br><br>Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d=
<br>Signed-off-by: Max Fillinger &lt;max@max-fillinger=2Enet&gt;<br>---<br>=
M src/openvpn/options=2Ec<br>1 file changed, 7 insertions(+), 1 deletion(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/16/2416/1</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/options=2Ec b/=
src/openvpn/options=2Ec</span><br><span>index f3abd59=2E=2Ee181019 100644</=
span><br><span>--- a/src/openvpn/options=2Ec</span><br><span>+++ b/src/open=
vpn/options=2Ec</span><br><span>@@ -7398,7 +7398,13 @@</span><br><span>    =
     size_t j;</span><br><span>         for (j =3D 1; j &lt; MAX_PARMS &amp=
;&amp; p[j] !=3D NULL; ++j)</span><br><span>         {</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            sscanf(p[j], &quot;%x&quot;, &=
amp;(options-&gt;remote_cert_ku[j - 1]));</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+            int ret =3D sscanf(p[j], &quot;%x&quot;, =
&amp;(options-&gt;remote_cert_ku[j - 1]));</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+            /* ret is the number of succesfully pars=
ed values, so it should be</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+             * exactly 1=2E */</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            if (ret !=3D 1 || options-&gt;remote_cert_ku[=
j - 1] &gt; 255)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
         {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+         =
       msg(M_FATAL, &quot;Invalid remote-cert-ku: \&quot;%s\&quot;&quot;, p=
[j]);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }<=
/span><br><span>         }</span><br><span>         if (j =3D=3D 1)</span><=
br><span>         {</span><br></pre><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">change 2416</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> =
Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: =
master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ia780b2e1d33d7=
2fe2ff38bca6561198d29c8f53d </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Number: 2416 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: Max Fillinger &lt;max@max-fil=
linger=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne =
Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;ar=
ne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--mE0LpHMz50M=--


--===============8311718294130363510==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8311718294130363510==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8311718294130363510==--

