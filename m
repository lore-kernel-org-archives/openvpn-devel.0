Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3371606A32C
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=KLVW06NI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kUIARLe/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=U4jEmNdH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=OMiEJrOZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IvmMQJa+IBovfHXvTXDmbmZ0eJlM49FSpzpwttfN43M=; b=KLVW06NIXfxVOEeZ4ei2E/Clj3
	qIx7pbZoRl8wGqLJmHkkf4dwS7/7BKlOMtg7b2unmTYzgDtX0cslqqzTSDJDlSuhHL3oQV1CLZ0PU
	ZxONwrWARmFdSAkgbbWDrLziaFsNVuW8lrFoa4tC1QVPrGq/kozfdeSkl/zu2ANGvk0Y=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdbE4-000000000Kz-0Y1I;
	Tue, 15 Dec 2026 22:42:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdbDn-000000000KD-0ndm
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:42:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AO086eByttjbZ1Vq9KAIbpn2aUEsEvKLP64xIdXbJyY=; b=kUIARLe/4yXK3b4JkrP00Wr2l7
 Rig6Als9D2wpDX4z05xAoRBql2fnBGluaNCc42RDecwynTtkjj5PiSLPg8G+3BXOnqcpcu9moYF7S
 zlqFDNG/F17xzHqlWjy9tLLgyt7aAnWI6kueKLJOd9+nhM7cc2Xtw0Y8DMeng/vfyJas=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=AO086eByttjbZ1Vq9KAIbpn2aUEsEvKLP64xIdXbJyY=; b=U4jEmNdHshkqPlFZPw3czcuHQs
 3bHEtn8dj9+idoK6SmSQwnlhBgCIbrqN0NciwpeFjxfpna6+G7upo53IDWdd3jk4SOUWX4fEMTZMU
 cGhchL7Qn4q2Ps5vxjkuPjl3jRxe6NR5tXW7uzasjhjjfXyxtc4LBXynQwHDR2erfbPA=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdbDa-000000001nY-44PK for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:42:00 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so9697185e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 14:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797374512; x=1797979312; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=AO086eByttjbZ1Vq9KAIbpn2aUEsEvKLP64xIdXbJyY=;
 b=OMiEJrOZ+5M1a84g0eAeJTsNMhjHBILQL1W1MSwE3TkpSmqW/m5IQg88SdPY/s0R/5
 o0qmWX9ZQpRo42+BoDfqa2fOya52GTcWVO/hl0KzTjUz33XVkZduItiKX+yihVUU0OeS
 U7UufJNeW9Q6UzctFwSG3V1zbyf7TtSYSJwBbRneOp+rEPIvPpXMvOFVoVmlUljrKhEK
 YNVXndp5g/m31QkxlUytEBPubBgU/NuLeYq08G+vd5+ZX7mHSUV5jHqGwNuJkMw4f8gq
 1WdM1QRCNLtuiZMOF30xb3Nf7MlaZ8HDpFMkbKl6VSk4SZTD8vKMJPW9d3yMJcb0BT6G
 W+EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374512; x=1797979312;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=AO086eByttjbZ1Vq9KAIbpn2aUEsEvKLP64xIdXbJyY=;
 b=rKzFl1uKefy+3D2kWW8IoUO6/RG42tmtbOT87h+9UgQEtbBboaivnxeVZTqYTCAfbn
 Kgjrs2U8pNolgv4QsnDdHGjKjOXjt9ZYntfF5v7c1NW+e/MnDfqBjgvTE7GcX17uN8uh
 l8QOk4tzBhbFWdYXnsECYZduz/G30lXizrdfR6lTRCV+VmWKdIszsZlsJVE9isG1LSQG
 pefR/Y+psgUAiANirQQ+U/G2sm96uG3/ZZrP0aiaGCoAg3MR1tEr3I2IZi9dYO8HvTsn
 JAgu5YrGF/Vozz10YYhGmePCnDVMC12VZCSgwfq7tvnDDOlW16dh09WPxX/8DyoOyl9n
 RNgQ==
X-Gm-Message-State: AB4q+uGZBdr6kXg6POEDOIxltuQOoFBiyoTDoEpKqM3FDiEuFKkaV0E0
 1fi+oryWpZ2GI1XG9V9Y2Aoz3sRhkDP6v0yYe35dZHkH9KrJ9OBAPZw+2XGG1/OswOCaq7TPNJh
 IjPpB46uA/cojOJQYm6TZpw5caKA0+SoQ8A1IrUT0Ikczec6qwYggzBXsju1mOtfDbcq+zy3aNG
 CtNYpKaA==
X-Gm-Gg: AZFdTZe3o0o7EX7A4nDHuWVCxpPs3bMKvdrnFO/mILSn99sNRwFEMul7sSRjD8+mGXv
 jUTDXzSZfoR8pzQBJ+/W4VrVWgbwAZhu3JDvzEudjz+kat0LRum71oW8V6f1HlpPfXeBCSg7QO4
 sxkVS77mFrahFFXtGoFY/6vpOMmS+8N7/3SF6IokLbHsXLcJaeYnrh76HapTKTTXC5vyPDU/iTn
 1Vj/hGziRrKXSgoSwWcR6MHq63JpS89H+r9hZvYFxkEbhCXL18exdzsvYSQ5kuGx5h0LNQkBAvH
 I2ucUzW2iPnbX9baw0dgKp+05E0KIv/yUXA5PM6PnNAcc9t9dVGZPUMgGMVGzO1ueSylGGSPOzF
 9PSYvJIjiMEzkZLERlzgJMn0ke7vbmolhJsGacSHZr2MIepaJPZtpwGrMljvTlMAzPRs4YnMpLH
 uCQV5E0qYFrNnYgp1/GCzF1DYYmCN7P57XJOdKRfrObLHrgPss+cbSg/csMIR6hgvPcft4RfPDO
 oUdH6NN+TpZ9cko1msnBOpMtmV/kztqdpW0Wi+L6/mno3UWGuP8HmBf870mgnYFgLGyvV1Jtp3z
 t1lfIYzW40ro+eroICAk8wBHJnc698sre2u6f2N0rSFahj4sXL72pWGsPg0VotfZ9vxMWkQJ82Z
 wuCGFxF++ZO+3+isGjGouHpSmOl0zIL5XjVZJb81lD2GfKObHksRbQ6Fa2j4Don3jJJjqJmBpcG
 IHqxbHDWlW3eBXyVjFp3xFqFeylfTU3z2Q9AKhSQ==
X-Received: by 2002:a05:600c:83c3:b0:4bc:3a74:5cd7 with SMTP id
 5b1f17b1804b1-4bd936a9e18mr7292665e9.15.1797374512261; 
 Tue, 15 Dec 2026 14:41:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93490ebdsm6418765e9.3.2026.12.15.14.41.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:41:51 -0800 (PST)
X-Google-Original-From: "Max Fillinger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 22:41:50 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1b15ad0f4beb353dde83e171b5d2f773e615d13c
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ea84ca014cbcc28fb273a07822411097ac6ec893-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdbDa-000000001nY-44PK
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Check that
 remote-cert-ku is parsed correctly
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
Reply-To: max@max-fillinger.net, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Max Fillinger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6262379776031964680=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6262379776031964680==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="paW8N8HFIWs="; charset=UTF-8

--paW8N8HFIWs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Max =
Fillinger, R=C4=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, =
R=C4=83zvan Cojocaru, 

I'd like you to reexamine a change=2E Please visit
=

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail

to look a=
t the new patch set (#4)=2E

The following approvals got outdated and were =
removed:
Code-Review+1 by R=C4=83zvan Cojocaru


Change subject: Check that=
 remote-cert-ku is parsed correctly
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

Check that remote-cert-ku is parsed correctly

If an=
 invalid remote-cert-ku was specified in the configuration, it
could lead t=
o OpenVPN silently ignoring the option and accepting
remote certificates wi=
th any (or no) key usage bits=2E Replace the sscanf
call with strtoul and v=
erify that the value makes sense=2E

Github: OpenVPN/openvpn/issues/1172
Re=
ported-by: Liheng Ji <jiliheng0123@gmail=2Ecom>
Change-Id: Ia780b2e1d33d72f=
e2ff38bca6561198d29c8f53d
Signed-off-by: Max Fillinger <max@max-fillinger=
=2Enet>
---
M src/openvpn/options=2Ec
1 file changed, 10 insertions(+), 1 d=
eletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/cha=
nges/16/2416/4

diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=
=2Ec
index 05583c6=2E=2E3b4d9b5 100644
--- a/src/openvpn/options=2Ec
+++ b/=
src/openvpn/options=2Ec
@@ -7399,7 +7399,16 @@
         size_t j;
         =
for (j =3D 1; j < MAX_PARMS && p[j] !=3D NULL; ++j)
         {
-           =
 sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
+            char *=
endptr =3D NULL;
+            unsigned long val =3D strtoul(p[j], &endptr, =
16);
+
+            /* The value should be one byte in hexadecimal=2E */
+ =
           if (val <=3D 0 || val > 255 || *endptr !=3D '\0')
+            {=

+                msg(msglevel, "Invalid remote-cert-ku: \"%s\"", p[j]);
+ =
               goto err;
+            }
+            options->remote_cert_k=
u[j - 1] =3D (unsigned int)val;
         }
         if (j =3D=3D 1)
       =
  {

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
=
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia780b2e1d3=
3d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerrit-PatchSet: =
4
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Reviewer: Ar=
ne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld =
<frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Max Fillinger <max@max-fillinger=2Enet>
Gerrit-Atten=
tion: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <fr=
ank@lichtenheld=2Ecom>

--paW8N8HFIWs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Max Fillinger, R=C4=
=83zvan Cojocaru=2E </p>
<p>Max Fillinger <strong>uploaded patch set #4</st=
rong> to this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2416?usp=3Demail">View Change</a></p><p>The following approvals go=
t outdated and were removed:
Code-Review+1 by R=C4=83zvan Cojocaru</p><pre =
class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pr=
e-wrap;">Check that remote-cert-ku is parsed correctly<br><br>If an invalid=
 remote-cert-ku was specified in the configuration, it<br>could lead to Ope=
nVPN silently ignoring the option and accepting<br>remote certificates with=
 any (or no) key usage bits=2E Replace the sscanf<br>call with strtoul and =
verify that the value makes sense=2E<br><br>Github: OpenVPN/openvpn/issues/=
1172<br>Reported-by: Liheng Ji &lt;jiliheng0123@gmail=2Ecom&gt;<br>Change-I=
d: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d<br>Signed-off-by: Max Fillinge=
r &lt;max@max-fillinger=2Enet&gt;<br>---<br>M src/openvpn/options=2Ec<br>1 =
file changed, 10 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"bl=
ocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/16/2416/4</p=
re><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;">=
<span>diff --git a/src/openvpn/options=2Ec b/src/openvpn/options=2Ec</span>=
<br><span>index 05583c6=2E=2E3b4d9b5 100644</span><br><span>--- a/src/openv=
pn/options=2Ec</span><br><span>+++ b/src/openvpn/options=2Ec</span><br><spa=
n>@@ -7399,7 +7399,16 @@</span><br><span>         size_t j;</span><br><span=
>         for (j =3D 1; j &lt; MAX_PARMS &amp;&amp; p[j] !=3D NULL; ++j)</s=
pan><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-            sscanf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_k=
u[j - 1]));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
    char *endptr =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            unsigned long val =3D strtoul(p[j], &amp;endptr, 16);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            /* The value should be one by=
te in hexadecimal=2E */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+            if (val &lt;=3D 0 || val &gt; 255 || *endptr !=3D &#39;\0&#=
39;)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                msg(m=
sglevel, &quot;Invalid remote-cert-ku: \&quot;%s\&quot;&quot;, p[j]);</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+                goto err;=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+            options-&gt;r=
emote_cert_ku[j - 1] =3D (unsigned int)val;</span><br><span>         }</spa=
n><br><span>         if (j =3D=3D 1)</span><br><span>         {</span><br><=
/pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2416?usp=3Demail">change 2416</a>=2E To unsubscribe, or for help writing =
mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2416?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </d=
iv>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D=
"display:none"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d=
 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2416 </div>
<div=
 style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:no=
ne"> Gerrit-Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank =
Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=


</body></html>
--paW8N8HFIWs=--


--===============6262379776031964680==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6262379776031964680==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6262379776031964680==--

