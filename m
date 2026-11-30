Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71529606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WePbM1hX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fbbgrh07;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Pre030J2;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AuBiMjs+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uys37l2lDy22jyUZnhT1EPCLlcKP+yJ+df6S2G34bSE=; b=WePbM1hX0ovSeKUZ7Zg+BDHCvN
	tmEwO3hWlxNxGZD5eNCadgD4f1UyI/YKe8UhWjIZKdKghbHhqzrEmlii3H6zuFsCkxv9bZqQJ25Nv
	1stgyveY2jResBXntdtaFkj1zr8nm9Pe0LJbfQuKzLR+UESA80vgs/PmFij4mMddjRG0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY9dM-000000003PK-0Fnb;
	Mon, 30 Nov 2026 22:14:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY9dL-000000003PA-04mZ
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:14:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fRd191oBdF8ZlDkbXcwvsrKc8ZOgBkyncB2hw4ns9q8=; b=fbbgrh07QWqkzTR7FxFlU/eAiL
 Pi4OwyqZWdEj2MgNhLwMv37aDf+qgbxE45wBNitOJfGkMpZDhjF9qYUKp8DAzxRW2xp2G+b58RlNv
 OpUyW4GmejAuCH4PeOwVZPe+9IM1+yEAq0t7NVUWXKmq0F0XjvoHhHac8mlUWfnQjaCE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fRd191oBdF8ZlDkbXcwvsrKc8ZOgBkyncB2hw4ns9q8=; b=Pre030J22i5MkjWuO3Y9Hkpwfx
 tjZ/CP58C0S8MTKokZ2VofNsb3zdbqqzAOoTk1uSCM/QcT5S0k6kYO2+noGQv1bALTVtCmnGXiM7i
 RiqtH3qRo0JdtJdAzb0ou/ApNJtCL2ddgmlCuwBkz3E4GI8buz42qzHa2R9D9szXgGlo=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY9dI-000000001Pb-0lhi for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 22:14:02 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so99850875e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 14:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796076834; x=1796681634; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fRd191oBdF8ZlDkbXcwvsrKc8ZOgBkyncB2hw4ns9q8=;
 b=AuBiMjs+EMW8AoDqiBgq1M4RtemJp1kr5TloJKyAdb9vnzJAatvh4obyBC3LlppQ0u
 4d/jgvT0BKTLdeO6EWoYbYuKfExDVksT44n+IT/ViBmxUEWTMmxuiYrZr/PzP1r48FcL
 moRNmXfm7a8vKY+qidO6uc6oZLYxLlEWLMmCSe5VGYNfg2MM066hG7fNGNjWf6AzHaOI
 Fzu4ziv/ETjp8bd9tQcYyJ6Iofy21aidCdLYQJ7tH7fwRob6RPsyQrZxgDb0kcZZagzw
 mhNYrWl6i95gMmhkUSC5YuNaZ26yjuwjraMklo9DTRhGnGAD22OI/UNc7LTlAqUvvS8G
 EEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076834; x=1796681634;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fRd191oBdF8ZlDkbXcwvsrKc8ZOgBkyncB2hw4ns9q8=;
 b=FKalVcdUaxy+X14/U3N1XrBOnaqP+JX11FDxo/EHRIJGVydCFqxqhlfkGK3dVYgZr4
 dK8sAddjKeVoIKxsmTyhiUMoWJ57oGxfXy2xI0Uo9juWcjYRAPJ/bGhdakGNqLUtFtNO
 9AM1E8wU24jY6V/jB8ZI6KsYUjYFfhTr8h52XZ/9kFpOkYyiQwy15Sfwvh9+Ywo/UTYL
 SqQgRarudzeKETiIp1V1wif60l6/WVVHYsQNn+TfFEGEd5pNL+g1rG9byRzncwCJI9t0
 Qvudy+Llk0b/OU8uEZaL43yFZVExu4GvDHeQjxiZkj9adGYYC/44e5hD3CkBiseUSP4B
 jGlw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7G1mkIc551YSuvK/M3wpVR2Kolb3Oh28l7PD3duEP7wosbOsHlmYRyJ4qBfQZo8D5Mr4KM6JgZWDNPW4Y@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9s29c1EP4v8RLycHsd10blNxR5DwcHwDOb5SjOlAGp6RkHDnf9
 Yk6gZelNJNHqR9NNinkC5TndDxFtBuRKa/hjz36fUVi5sDmapnvmAhIT3U7TcF7EetDii0+rgJN
 bZEFnqxTsceNnvt29Y04V0ZvTSOzAwsRi6KMEXhaBnvbhehRzMGu67Ylm/PlKudu6V+jZ
X-Gm-Gg: AZFdTZcO1xEKroSn3nPy1QKYO1uDAauMfPYrjOBf1TOJeVeps9HV0y2tlkzs4NwU+VN
 zKOofiMZl0NNiKGsDn7ae/wiKl3yZKQGBxl8sft2Ac2xXEESTAPzCrkCEkpHctSt1v4wI5qfDKV
 xavUGEE9G+vHIbY0f+O9hzej14/Ul8NpRZo14NlFR5QI10+q93fnnzHKNP/ZqlkRP9GQsrUiSJI
 1DRHkSTgtyL+ywKUKUfDiSCvxvXiw5nUlr+zMqUxDpr/JJpq7TzV0zIxkBopsjeSHbCmU31uGy2
 LDu5N1suNGztLY2l6jNzZpjleclfZXy87RXkLGRc3NVrWjp3j6ayGr9TJl0slftPgRvNXL4SFhX
 oz4Z9PE4weZwqnN06UwBEBNeLrvwlfIltWYQpv/CUahBhDUhZdOV9EGQNJfL3y8aKRg6s+glD4Z
 YrPmJlPKYoiqfE9o5rhY6lZsLsDZqx5hyxl52wZ3ILAaloI8/62HnCeHm/u0n4NN5/ORmMR5OVE
 3OfmqV781pLXafyDWpJpCm+Ks5gGmE0AxhZX7yYViV7z+fHYXhJDpzXbFKqlZM82/ZHhFGu1bUO
 9/Xyw2xodKklxSr+Rr49lFKWELppM5w5djOmXRNogCU+xA2d+FAq0+Py4Dfrdt+lVQ4J28+MHVw
 9mN5cyEz2E6f0NXEyAgD8GVIf2PhQBkKM/KyGnm188VzGgGS3wv/gwpvtlilZcA+PLSBLC7WL5c
 LJ6Bd3nYA+vR/VzkU=
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr681600565e9.24.1796076833407; 
 Mon, 30 Nov 2026 14:13:53 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d1bsm69270509f8f.8.2026.11.30.14.13.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:13:53 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 22:13:52 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7
X-Gerrit-Change-Number: 2376
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2376?usp=email>
X-Gerrit-Commit: 14a6d88531a69da49b5fd6dcb4027d4ab5aed880
In-Reply-To: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
References: <gerrit.1796042103000.I21c051e6fa7b89904da2d4d6ec4770c94bc44af7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQyMTAzMDAwLkkyMWMwNTFlNmZhN2I4OTkwNGRhMmQ0ZDZlYzQ3NzBjOTRiYzQ0YWY3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9232604423200a9dd80b5dd5710db73937454feb-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY9dI-000000001Pb-0lhi
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: don't crash
 on a missing list --hwid value
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6692373265438510898=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6692373265438510898==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6tL3hQg8zhA="; charset=UTF-8

--6tL3hQg8zhA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2376?usp=3Demail )

Change subject: tapctl: don't crash on a mi=
ssing list --hwid value
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

tapctl: don't crash on a missing list --hwid value

"tapctl list=
 --hwid" without a value crashed in wcslen(), and a value
too long for the =
hardware ID buffer made memcpy_s() fail=2E

Warn and ignore --hwid in both =
cases, as the create command does=2E

Change-Id: I21c051e6fa7b89904da2d4d6e=
c4770c94bc44af7
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acke=
d-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2376
Message-Id: <20261130152742=2E17661-1-ge=
rt@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@=
lists=2Esourceforge=2Enet/msg42244=2Ehtml
Signed-off-by: Gert Doering <gert=
@greenie=2Emuc=2Ede>
---
M src/tapctl/main=2Ec
1 file changed, 13 insertion=
s(+), 4 deletions(-)




diff --git a/src/tapctl/main=2Ec b/src/tapctl/main=
=2Ec
index 6697d14=2E=2E12ab270 100644
--- a/src/tapctl/main=2Ec
+++ b/src/=
tapctl/main=2Ec
@@ -512,11 +512,20 @@
     {
         if (wcsicmp(argv[i], =
L"--hwid") =3D=3D 0)
         {
+            if (++i >=3D argc)
+          =
  {
+                fwprintf(stderr, L"--hwid option requires a value=2E I=
gnored=2E\n");
+                break;
+            }
+            /* leave=
 room for the two terminating zeros */
+            size_t len =3D wcslen(a=
rgv[i]);
+            if (len > _countof(szzHwId) - 2)
+            {
+    =
            fwprintf(stderr, L"--hwid value is too long=2E Ignored=2E\n");
=
+                continue;
+            }
             memset(szzHwId, 0, s=
izeof(szzHwId));
-            ++i;
-            memcpy_s(szzHwId,
-        =
             sizeof(szzHwId) - 2 * sizeof(WCHAR),
-                     arg=
v[i], wcslen(argv[i]) * sizeof(WCHAR));
+            wmemcpy(szzHwId, argv[=
i], len);
         }
         else
         {

-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch:=
 master
Gerrit-Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc44af7
Gerrit-=
Change-Number: 2376
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--6tL3hQg8zhA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2376?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">tapctl: don&#39;t crash on a missi=
ng list --hwid value<br><br>&quot;tapctl list --hwid&quot; without a value =
crashed in wcslen(), and a value<br>too long for the hardware ID buffer mad=
e memcpy_s() fail=2E<br><br>Warn and ignore --hwid in both cases, as the cr=
eate command does=2E<br><br>Change-Id: I21c051e6fa7b89904da2d4d6ec4770c94bc=
44af7<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Ac=
ked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376<br>Message-Id: &lt;2026113015=
2742=2E17661-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archi=
ve=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42244=2Ehtml<br>Signed-=
off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/tapctl=
/main=2Ec<br>1 file changed, 13 insertions(+), 4 deletions(-)<br><br></pre>=

<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/src/tapctl/main=2Ec b/src/tapctl/main=2Ec</span><br><span>=
index 6697d14=2E=2E12ab270 100644</span><br><span>--- a/src/tapctl/main=2Ec=
</span><br><span>+++ b/src/tapctl/main=2Ec</span><br><span>@@ -512,11 +512,=
20 @@</span><br><span>     {</span><br><span>         if (wcsicmp(argv[i], =
L&quot;--hwid&quot;) =3D=3D 0)</span><br><span>         {</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            if (++i &gt;=3D argc)</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                fwprintf(stde=
rr, L&quot;--hwid option requires a value=2E Ignored=2E\n&quot;);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+                break;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+            /* leave room for th=
e two terminating zeros */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            size_t len =3D wcslen(argv[i]);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            if (len &gt; _countof(szzHwId) -=
 2)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+                fwprin=
tf(stderr, L&quot;--hwid value is too long=2E Ignored=2E\n&quot;);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                continue;</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+            }</span><b=
r><span>             memset(szzHwId, 0, sizeof(szzHwId));</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-            ++i;</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-            memcpy_s(szzHwId,</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                     sizeof(szzHwId=
) - 2 * sizeof(WCHAR),</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-                     argv[i], wcslen(argv[i]) * sizeof(WCHAR));</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+            wmemcpy(szzHwId, a=
rgv[i], len);</span><br><span>         }</span><br><span>         else</spa=
n><br><span>         {</span><br></pre><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail">change 2376</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2376?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> =
Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: =
master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I21c051e6fa7b8=
9904da2d4d6ec4770c94bc44af7 </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Number: 2376 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razv=
anc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-d=
evel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--6tL3hQg8zhA=--


--===============6692373265438510898==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6692373265438510898==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6692373265438510898==--

