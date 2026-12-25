Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88857606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 19:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BZmWKZlw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ut2/dW3j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l6yn9XnF;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=F+E6COru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=obaKv5OGWozgc/rDdhFcfZPhN23lUbMTW4Vc1UrCS/8=; b=BZmWKZlw6d5m0wkyxa4259wk/a
	jM0x/zCBmfCcg+ARTbGsNfRfJdVflxxPGZsv7fA51ndTqHcuEUsu3PB019xg2VpdQZ2C74EAa7tBl
	b8+jrSpT2TOKiKs0IybFw0yKK/IHFu8Gz02OrvUlOIVTr55km2w5t3AZ44sPqHz0J7Ls=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhBOA-000000002YR-1Zlu;
	Fri, 25 Dec 2026 19:55:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhBO9-000000002YL-0u3P
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 19:55:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3Wg725HyLlw4Zi/YVozPk2HDokvDck/5uKC+O/5Hl2w=; b=Ut2/dW3jFleSzlQpoXav3QAUHy
 MuXxyIbZKo9ApgoRjppI69knnXOtgxMkdYYSNQMYYJqU7QtKWiWjZ0om62kvBFLcTJtoHAwV4spcK
 5vmc82pYp+hisDAzBLMrMmOafDIzj7nZf16ToQnLBhxF0N40YW/CkD9qRLlR/G7td8OQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=3Wg725HyLlw4Zi/YVozPk2HDokvDck/5uKC+O/5Hl2w=; b=l6yn9XnFrWIsi4WFIOPFCqXC95
 3HuQBibhKReEJ27xIDz1IhMQGa1d6usQrcllkRrtKRbKycb+6mNEVFWsDjKifo7kjNSkAOhDPljmj
 9pL0A6WaFj+kGJbdMyJmR3hAyj2LMk1lL0sr89dB2u3ThQBrCZNI88nf9xuncz9p+WlU=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhBO7-000000000aF-3TCH for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 19:55:41 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso2338028f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 11:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798228533; x=1798833333; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3Wg725HyLlw4Zi/YVozPk2HDokvDck/5uKC+O/5Hl2w=;
 b=F+E6COruss/zejAgoB/tQFllJVi4/aiVR6c/hbO76ACRrSBaAXKXpY49LOM3Toscfh
 v+6EcGbXRl5I5zWmtJTHyC6d9F8c9kL0PXw6Q+n46ebOBYFed4jlg7QyWC8palLC1dKp
 DMkQVGXHs8yOIRynMkCNacHzd1rMUjyJL0T4uzzWYJPrR9P8DlGJC5a/i/Jx4Sg6uSyo
 ugBAD87bMywp/3YtUdBDpb+ZRP7U2RKALPvIr9kWFpw7aS7IK0OW9/vZjcejKiNsZFAL
 0QDvdpHaU5xhqUECF+TrsPnPQpL0klxDsnxvyqv45xvZH7nUcy4ycnQGdMYmXgkUOLs5
 GJOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798228533; x=1798833333;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Wg725HyLlw4Zi/YVozPk2HDokvDck/5uKC+O/5Hl2w=;
 b=VbJo7ltv3eJo4hAHF+knOdEk6UqQP9EBdytsMfHN/35oybdjrIHbEzo6u8Jc1wUb6t
 qZo+fzw/A2j7FEazIJnhztxqB8j1J/4qYtpl7zWj1i4fc47fbxHpde8Gjk/m7CVMiI81
 HHwOOurw0uhqjZqvt8DZFm2OCoKOnMJMDNReaQZRhTdi367udrHJIo4xvyKZDj5+UKOo
 tcrmU+Rkq3Hk9MecCY4xNgVcpiF2j1oWQMOBsvLFmSk0quBn6It/3/zgcl0SkIlp4yk7
 XqWtDHAZepeP5Wqxl8WrOjW5ExMdVB8AK9fImdwwRCsyQ7jnqcmw0Hb5ryIUi3Csc1fQ
 3Anw==
X-Gm-Message-State: AB4q+uEJTzE+EW2GwlC6ZMcfrQ1fIxU8JfEqFHHp1Tax16mPX2Lyi9xQ
 bgqKg7UjGsOnvM7DoYtC9q03LHwBkWKFMy12dt8f0Lmk+wXW/LCktIGZb3HgSRXWQ3nhScLiBF2
 ENS1YZf/YxQIk4LkUWWPX5YqI//y0uNPpdD8wZYbaHVJRiy0/tq4tIrJW6TYoLi5BPatH5eAkrL
 XSA88Oxg==
X-Gm-Gg: AZFdTZcitHUaSbIRK+a5orwqnBz+Bm5KonrNvm5WZO+Bn9OfVTgsmpZx7mcDE+700m/
 BjNa9gv9gggKTT7a2GVSXPwFao6l2n6gzyghOuNYOB9EzwySEmiUKn15h3TSR2qO448v/SVz3nH
 k/MorNMGuc9AnQWtaq4Q5vrArPQpfnqF0RC7mD7ULWFPwxS5wZ1ew4tbLp7ykw6HuKgsQUkRXon
 C+sqfChy/4NoxBpydA2usNYgQsCUEwP9Mye+HcYnwXXMYVIN+wmLi0P96+IlTMRhTN4JD5tXfDj
 lZb4tRLH3z3Q8+u6uBDps9nP/Dm1RaAQxCH3l6RVZWlF8prl56Ly7b8Eu0vx/W5d+jjcN+gGtSa
 P56Kh9bHoZGWrp3MKao8JAu0CUuD+yW8ZL7ipIsixqOBKmgagw1Oduv3MC8ofVLz1azxIX0U2qi
 vTPAJc5DMKYYyjOxhCaVY7cL4NbZ3JWjbdoobA7pzze0uUdpKFjJtvXVW0sYSg83LsOXcN6KQGx
 yAwP1I2htArjjs5rBEV2c/ZJxoqmvsOGZgAXyqDVZDeztPo8mjQTqBsT7Gu90ewZKn4EnrZYa9v
 RUke4amvq2STV5ZhB+hKKtUgOb4EGF62bUhg59D6QUnClbMpdyywTbJFrWUefU+vN7Ypqdo3CYG
 kdzL7K3BL5NsKMhqQeu5nJwdUDPH6bDNs0s2VIFZpA+s/zFBLHyoOzJZ/noKNcLnrxz+ld6w6Jo
 I4v93MMdVt6l3BBXkX3I1pfNKSqD/uus2vmV6zGg==
X-Received: by 2002:a05:600c:3501:b0:4bc:1cc8:9500 with SMTP id
 5b1f17b1804b1-4bdccf635a4mr262413245e9.15.1798228532987; 
 Fri, 25 Dec 2026 11:55:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm26503859f8f.33.2026.12.25.11.55.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 11:55:32 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 19:55:32 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I84fbcf7996de82079f441a34ce3f8e93fc3add85
X-Gerrit-Change-Number: 2479
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2479?usp=email>
X-Gerrit-Commit: 1f2dca64d1fa02c719f0d08dd4fb9422ca15914c
References: <gerrit.1798228531000.I84fbcf7996de82079f441a34ce3f8e93fc3add85@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MjI4NTMxMDAwLkk4NGZiY2Y3OTk2ZGU4MjA3OWY0NDFhMzRjZTNmOGU5M2ZjM2FkZDg1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <23ee8a425a6a7cb39d0ec779d265eecca9c9ad18-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhBO7-000000000aF-3TCH
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: tun: don't loop
 forever on an overlong registry key name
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
Content-Type: multipart/mixed; boundary="===============1546317715229574447=="
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1546317715229574447==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MnM7uommHlQ="; charset=UTF-8

--MnM7uommHlQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2479?usp=3Demail

to review the following change=2E
=


Change subject: tun: don't loop forever on an overlong registry key name
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tun: don't lo=
op forever on an overlong registry key name

In get_tap_reg() and get_panel=
_reg(), the continue after a failed
checked_snprintf() skipped the index in=
crement, so the same registry
entry was read again forever=2E Increment the=
 index in the for statement=2E

Change-Id: I84fbcf7996de82079f441a34ce3f8e9=
3fc3add85
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/=
openvpn/tun=2Ec
1 file changed, 2 insertions(+), 6 deletions(-)



  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/79/2479/1

diff =
--git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2Ec
index d193a2a=2E=2E5d07e1=
f 100644
--- a/src/openvpn/tun=2Ec
+++ b/src/openvpn/tun=2Ec
@@ -3644,7 +36=
44,6 @@
     DWORD len;
     struct tap_reg *first =3D NULL;
     struct ta=
p_reg *last =3D NULL;
-    int i =3D 0;
 
     status =3D RegOpenKeyEx(HKEY=
_LOCAL_MACHINE, ADAPTER_KEY, 0, KEY_READ, &adapter_key);
 
@@ -3654,7 +3653=
,7 @@
     }
 
     msg(D_TAP_WIN_DEBUG, "Enumerate drivers in registy: ");=

-    while (true)
+    for (int i =3D 0;; ++i)
     {
         char enum_n=
ame[256];
         char unit_string[256];
@@ -3744,7 +3743,6 @@
           =
  }
             RegCloseKey(unit_key);
         }
-        ++i;
     }
 
 =
    RegCloseKey(adapter_key);
@@ -3759,7 +3757,6 @@
     DWORD len;
     st=
ruct panel_reg *first =3D NULL;
     struct panel_reg *last =3D NULL;
-    =
int i =3D 0;
 
     status =3D RegOpenKeyEx(HKEY_LOCAL_MACHINE, NETWORK_CON=
NECTIONS_KEY, 0, KEY_READ,
                           &network_connections_=
key);
@@ -3769,7 +3766,7 @@
         msg(M_FATAL, "Error opening registry k=
ey: %s", NETWORK_CONNECTIONS_KEY);
     }
 
-    while (true)
+    for (int=
 i =3D 0;; ++i)
     {
         char enum_name[256];
         char connecti=
on_string[256];
@@ -3841,7 +3838,6 @@
             }
             RegCloseK=
ey(connection_key);
         }
-        ++i;
     }
 
     RegCloseKey(netw=
ork_connections_key);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2479?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change=
-Id: I84fbcf7996de82079f441a34ce3f8e93fc3add85
Gerrit-Change-Number: 2479
G=
errit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: ope=
nvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>

--MnM7uommHlQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2479?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">tun: don&#39;t loop forever on an overlong registry key=
 name<br><br>In get_tap_reg() and get_panel_reg(), the continue after a fai=
led<br>checked_snprintf() skipped the index increment, so the same registry=
<br>entry was read again forever=2E Increment the index in the for statemen=
t=2E<br><br>Change-Id: I84fbcf7996de82079f441a34ce3f8e93fc3add85<br>Signed-=
off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openv=
pn/tun=2Ec<br>1 file changed, 2 insertions(+), 6 deletions(-)<br><br></pre>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/79/2479/1</pre><pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/src/openvpn/tun=2Ec b/src/openvpn/tun=2E=
c</span><br><span>index d193a2a=2E=2E5d07e1f 100644</span><br><span>--- a/s=
rc/openvpn/tun=2Ec</span><br><span>+++ b/src/openvpn/tun=2Ec</span><br><spa=
n>@@ -3644,7 +3644,6 @@</span><br><span>     DWORD len;</span><br><span>   =
  struct tap_reg *first =3D NULL;</span><br><span>     struct tap_reg *last=
 =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    int i =
=3D 0;</span><br><span> </span><br><span>     status =3D RegOpenKeyEx(HKEY_=
LOCAL_MACHINE, ADAPTER_KEY, 0, KEY_READ, &amp;adapter_key);</span><br><span=
> </span><br><span>@@ -3654,7 +3653,7 @@</span><br><span>     }</span><br><=
span> </span><br><span>     msg(D_TAP_WIN_DEBUG, &quot;Enumerate drivers in=
 registy: &quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 while (true)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    fo=
r (int i =3D 0;; ++i)</span><br><span>     {</span><br><span>         char =
enum_name[256];</span><br><span>         char unit_string[256];</span><br><=
span>@@ -3744,7 +3743,6 @@</span><br><span>             }</span><br><span> =
            RegCloseKey(unit_key);</span><br><span>         }</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        ++i;</span><br><span>     }=
</span><br><span> </span><br><span>     RegCloseKey(adapter_key);</span><br=
><span>@@ -3759,7 +3757,6 @@</span><br><span>     DWORD len;</span><br><spa=
n>     struct panel_reg *first =3D NULL;</span><br><span>     struct panel_=
reg *last =3D NULL;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
  int i =3D 0;</span><br><span> </span><br><span>     status =3D RegOpenKey=
Ex(HKEY_LOCAL_MACHINE, NETWORK_CONNECTIONS_KEY, 0, KEY_READ,</span><br><spa=
n>                           &amp;network_connections_key);</span><br><span=
>@@ -3769,7 +3766,7 @@</span><br><span>         msg(M_FATAL, &quot;Error op=
ening registry key: %s&quot;, NETWORK_CONNECTIONS_KEY);</span><br><span>   =
  }</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
    while (true)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+   =
 for (int i =3D 0;; ++i)</span><br><span>     {</span><br><span>         ch=
ar enum_name[256];</span><br><span>         char connection_string[256];</s=
pan><br><span>@@ -3841,7 +3838,6 @@</span><br><span>             }</span><b=
r><span>             RegCloseKey(connection_key);</span><br><span>         =
}</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ++i;</span><=
br><span>     }</span><br><span> </span><br><span>     RegCloseKey(network_=
connections_key);</span><br></pre><p>To view, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2479?usp=3Demail">change 2479</a>=2E To unsu=
bscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2479?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I84fbcf7996de82=
079f441a34ce3f8e93fc3add85 </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 2479 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div=
>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--MnM7uommHlQ=--


--===============1546317715229574447==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1546317715229574447==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1546317715229574447==--

