Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA5C606A32D
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=c2Sava5n;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=V7OinjvG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DaUAPaAB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WrS+wdU8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=qn5iR8ft2hd7JopS4NWZOoO+eLJqnn7O4Lw+3PfFAJ8=; b=c2Sava5n2/Bch+MK68DF8XTRL/
	kSlCIrP9RNn69YYDKS2W6MJGgV1F3PKlme7HT87xH0mKtk3/wjecNcknxpI6YzFeDzwsNF+PZd5H7
	G4NNd2VP1V/MQOwrKCtDPWxO79Hzph7QJjKBRapW/pC6ybG4b9earMQHN7pTDnMS0yOU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xejE6-0000000073b-1inV;
	Sat, 19 Dec 2026 01:27:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xejDy-000000006vi-1zx1
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:27:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gtzkpMxrEr9BUhELqw9GJc5dI7SuWVNk+VxsX+4WdSs=; b=V7OinjvGI+huo3Nn8AUariF5Gm
 frjri1IOCazSVoerbGDD0ZW9nOZY9ynS5P1RbKrfny6DXCJcH2SRUj9xW+uPJLTM2ZYMi6NRD4wHY
 ZbpL0igK17d9J1iM0LPrMKBUGJq0BtPAZe8PWxXucsaQ2E9BVHuQva+ol8phLP9M8JnI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gtzkpMxrEr9BUhELqw9GJc5dI7SuWVNk+VxsX+4WdSs=; b=DaUAPaABDlQtrQFl0K9HB+hEKp
 y8uQ7yn7+/zeljd4kGnDESmf36iKq5ZeBLTCgekAGLebl5tigCs4xrHBfLnfQ4aFeTaCyTkCw+Z4s
 aVIrLw+pQDsO6P++qvf23hgbHAbXQsN51/U9wJe8qL84ish6hhG5ZxmCbAdajc7D1j04=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xejDx-000000004Qk-3XI3 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 01:27:02 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so24947185e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 17:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797643615; x=1798248415; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gtzkpMxrEr9BUhELqw9GJc5dI7SuWVNk+VxsX+4WdSs=;
 b=WrS+wdU8HhSafQLHt5pfw1xx94I+WkuQAx6apWj7njgzZixi+6DD1IbzBi0sgZUfX0
 eJcxEBtlOTaYbZL6KODJnfbQb5zLB8Z/34supKtoobEqeAHyMtpD8pce5Hluonn1fxwQ
 QEk9D3t9qrWF+sszJtKn8ZX9SspuFtffmUS/L5qFK/LlojX1R6vtxGlHqIl5eeOz2KRb
 b/2pP0Y4Mjqvmy/FlGyfxt8vVf0W35v7f+kcZTdAoYxt24y6WoEJiY/1Cv+YV6hrPRWc
 0r2Q13t7KA3xGN0z2AzrDQJirlzizv3n/bvW/TMM5FIhrlgfvcyMYZCoVz/+bh0GXfgV
 E63Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797643615; x=1798248415;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gtzkpMxrEr9BUhELqw9GJc5dI7SuWVNk+VxsX+4WdSs=;
 b=pThQ4oWfmV9fmD+tqUDGzkj5Gqcp2Jhkmt6mJYNynvBZlZUaJKJS4vsbEOCcc2DedW
 zB6a261XqSQt1Ck55t80VcI7/OPqYCS9PUVe8jstAITT0P8hPaonhQA6ij8YkUQ3LVzF
 5exmuUur2NTH0mYEWP5RLoFQUrqu3/9NGVbLna0EIs0ilpiK+fIR3WCSXAHuVoByz28O
 WvNGGAVcGuRGa9UocKHpOAS6d+lAVYQ8T9IbSFtty9/zYC8fSbTtIEFlNoiEkraZ0Tqx
 2WgddvVxfsf1NVl+mpw/BBMUOWSMEK6aLD9jgAF75A9AXLRpHd+Qkzki0RKbVrKdubws
 Y0Ig==
X-Gm-Message-State: AB4q+uFapNX8lHxpxm6rxrZgztXDjhR5p7nZoFNvydQWhQT8uJcKwDIy
 dZT7ZDHMTmz2uu5ZoaSxTrqg7agvctqPT4cDRLzx2dn3ajpfooD+ikIt+vAH8GLmUKEsbJVWwBg
 S/pSS7j49Z/YVRRzScRMPxzvFuQxc/nYQDINijHjkzThLUD2JuRjaaWzn2E2AFT/ngtsFW7YOLz
 VVugsZkQ==
X-Gm-Gg: AZFdTZexvHFmzz3ZLjKyRAQULHZNomuabzpjXbeyCj2rEMfBDEqIhrz7CSoewH4f2ym
 Jls5EWcaZnTuq5466Pg0Z4R5epjYGUjdyuXEeocuJTtF5NKcl20WYPuATVifaJo6Fo4iX0bR1Dc
 2c3eL1G0VU/m7QYbJBKjus64YcA+NU6+br8FPDtTg+W5lf8XhrJnxjMEU/EE9uHEVgWSNnZH1kw
 qIqrZvmZcL8ZSDoZuNFNiLDnvPJE0CE3At+iLOQtc9tgExPLhObNQ8DAkrOUKQSW4faipa8qwT3
 seCuAy6c2X7r9qCseVyeFDLb+Q1DH++HQRtTy8toa207refmBVTJu/wc20F8seyJNOI5lpYq56A
 px91awWTs5lCbTTVvb2BbTxdUuZWeAGspMZFbmMOdk16l/J9Uk4LYAR/bYhKBemOMEnws+/pEHY
 9UsK+8IF3UODScBGen3nM2XQiEv9XwkEHSqphid5lEowI4mCSARnK+dlRUn7PFaUzFTn+dqj6id
 6VxvajCJlnA0f8yyhh1uWzfQxJ7JPPOE7j1dwNyOAtHWjYHC/jkBOK5cHZnQUgub8e7tztb9jTC
 B/YR6Ir1F9IUIHkRW4GdL3Im+uNAjElWMCSYOlrfbmaJVdBF9l9vRtjt0PIc6JPMYAGv0FFXJf7
 BC43zAL0IEgPx0ztVB/c5i07cMYfP99fAnlPhfcmAkufCEJrX0f5h/XEPCGuFrL2Xx+AHTn28GF
 fPvXhlyoza1ac89EI5KJ8V4qvxanAMnjXM1p7gGw==
X-Received: by 2002:a05:600c:34c9:b0:4bd:ad09:abff with SMTP id
 5b1f17b1804b1-4bdb254f237mr1234595e9.19.1797643615183; 
 Fri, 18 Dec 2026 17:26:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ae2b32sm78609965e9.4.2026.12.18.17.26.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:26:54 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 01:26:54 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: d9eb7165a775aa7ce7eeb8e3ee6e2d229ce82d75
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f5a790b7b0fda36bcf0e2f0f46bfcad164c12a56-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xejDx-000000004Qk-3XI3
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3384703610277372616=="
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3384703610277372616==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zvOOZLd/Wpo="; charset=UTF-8

--zvOOZLd/Wpo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2449?usp=3Demail

to review the following change=2E
=


Change subject: env_set: Clear the temporary copies of an env value
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

env_set: Clear t=
he temporary copies of an env value

setenv_str_ex() copies the value with =
string_mod_const() and builds the
"name=3Dvalue" string in a local gc arena=
, then releases both with
gc_free() without clearing them=2E env_set_add() =
keeps its own copy, and
remove_env_item() clears that one when the variable=
 is deleted, but the
two temporaries stay in freed memory=2E For --auth-use=
r-pass-verify scripts
and plugins the value is the client's password, set o=
nce per
authentication in verify_user_pass_script() and verify_user_pass_pl=
ugin()=2E

Clear both temporaries before gc_free()=2E

Found by scanning fr=
eed heap blocks for a known password on a server with
--auth-user-pass-veri=
fy via-env: every client authentication freed two
blocks from setenv_str_ex=
() holding the password=2E With this change, none=2E

Assisted-by: Claude C=
ode:claude-opus-5-5
Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
Si=
gned-off-by: Hansaem Wi <hansaemw@gmail=2Ecom>
---
M src/openvpn/env_set=2E=
c
1 file changed, 5 insertions(+), 0 deletions(-)



  git pull ssh://gerri=
t=2Eopenvpn=2Enet:29418/openvpn refs/changes/49/2449/1

diff --git a/src/op=
envpn/env_set=2Ec b/src/openvpn/env_set=2Ec
index 9494851=2E=2Eed8a22c 1006=
44
--- a/src/openvpn/env_set=2Ec
+++ b/src/openvpn/env_set=2Ec
@@ -375,6 +3=
75,11 @@
 #if DEBUG_VERBOSE_SETENV
         msg(M_INFO, "SETENV_ES '%s'", s=
tr);
 #endif
+        /* env_set_add() keeps its own copy, which is cleared=
 when the
+         * variable is deleted=2E The value may be a password, s=
o clear the
+         * temporary copies before gc_free() releases them=2E =
*/
+        secure_memzero((char *)str, strlen(str));
+        secure_memze=
ro((char *)val_tmp, strlen(val_tmp));
     }
     else
     {

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732=
b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 1
Gerrit-Owner: Han=
saem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@=
rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--zvOOZLd/Wpo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Hansaem Wi would like Arne Sc=
hwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">View Change</a></p><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">env_set: Clear the temporary copies of an env value<br><br>setenv=
_str_ex() copies the value with string_mod_const() and builds the<br>&quot;=
name=3Dvalue&quot; string in a local gc arena, then releases both with<br>g=
c_free() without clearing them=2E env_set_add() keeps its own copy, and<br>=
remove_env_item() clears that one when the variable is deleted, but the<br>=
two temporaries stay in freed memory=2E For --auth-user-pass-verify scripts=
<br>and plugins the value is the client&#39;s password, set once per<br>aut=
hentication in verify_user_pass_script() and verify_user_pass_plugin()=2E<b=
r><br>Clear both temporaries before gc_free()=2E<br><br>Found by scanning f=
reed heap blocks for a known password on a server with<br>--auth-user-pass-=
verify via-env: every client authentication freed two<br>blocks from setenv=
_str_ex() holding the password=2E With this change, none=2E<br><br>Assisted=
-by: Claude Code:claude-opus-5-5<br>Change-Id: Ief6cb27f745adf127847bc19667=
32b702ba267e3<br>Signed-off-by: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt;<br>=
---<br>M src/openvpn/env_set=2Ec<br>1 file changed, 5 insertions(+), 0 dele=
tions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn refs/changes/49/2449/1</pre><pre style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/env_se=
t=2Ec b/src/openvpn/env_set=2Ec</span><br><span>index 9494851=2E=2Eed8a22c =
100644</span><br><span>--- a/src/openvpn/env_set=2Ec</span><br><span>+++ b/=
src/openvpn/env_set=2Ec</span><br><span>@@ -375,6 +375,11 @@</span><br><spa=
n> #if DEBUG_VERBOSE_SETENV</span><br><span>         msg(M_INFO, &quot;SETE=
NV_ES &#39;%s&#39;&quot;, str);</span><br><span> #endif</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+        /* env_set_add() keeps its own =
copy, which is cleared when the</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+         * variable is deleted=2E The value may be a password, =
so clear the</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
  * temporary copies before gc_free() releases them=2E */</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        secure_memzero((char *)str, s=
trlen(str));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
 secure_memzero((char *)val_tmp, strlen(val_tmp));</span><br><span>     }</=
span><br><span>     else</span><br><span>     {</span><br></pre><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Dema=
il">change 2449</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2449?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>
<=
div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"di=
splay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerr=
it-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2449 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--zvOOZLd/Wpo=--


--===============3384703610277372616==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3384703610277372616==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3384703610277372616==--

