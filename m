Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583B1606A31F
	for <openvpn-devel@archiver.kernel.org>; Mon, 28 Dec 2026 18:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=FYVkvbpx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=f4Gyrsnq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=m2I4tVWQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GtRla6vZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YAJsyxIZu/QPMpqz/mufn/CecVbqiGrm8kHNYO4wDPU=; b=FYVkvbpxHGszFDhs3zpvvt8U2x
	bFj6/9C/4F80ySf69V1+1HazufhBBIv37sxNCvdWnGtQxpU20F3hvwrYxbmGMZcsFX5JyQF5wNp1W
	CPM/P4TU3TVn9yx9CI7YxdSXCIE2M8atkC+wSER/95aZ44Bk4N8LU0KiYSl0xosVz1dI=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiFCI-000000004M3-2REy;
	Mon, 28 Dec 2026 18:11:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiFCH-000000004Lw-1Tru
 for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 18:11:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/lI4nqnUJLs3a5L/Kh7NxB1s37RLw4gpyGFnWdlfnPE=; b=f4Gyrsnqa3YlZ7RF4p/5a9+9Am
 zcTUjI0rRl+dtZWi8/gzojPRAzPwBo5gEXZqAu13UbP5WbbK9/JBEDmWBZ8kmQuiZvLyfLscs/PoU
 lA4ViUYo/yceXCZ9SGt4iTBIeudOWyu2u7b1xG261bcq6/It3jlVhVG6/fDYOlhCubbY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/lI4nqnUJLs3a5L/Kh7NxB1s37RLw4gpyGFnWdlfnPE=; b=m2I4tVWQBS1AJPy+RN1VaRKorY
 htDBBgY32qaBMiAqeZstQm90NsLyM8881sj3Qemx+weYmNhcLOr+Z3AVZ7rLGhxFbXwtkd3rBt3ln
 Z8z+kEcsoA8FPNyUZs83A9CXGJSm3DTGhviWCwxi+neTTjVwBmgtodQd3tCd1O3L2C/4=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiFCE-000000008Gx-3p9N for openvpn-devel@lists.sourceforge.net;
 Mon, 28 Dec 2026 18:11:47 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so3378020f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 28 Dec 2026 10:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798481500; x=1799086300; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/lI4nqnUJLs3a5L/Kh7NxB1s37RLw4gpyGFnWdlfnPE=;
 b=GtRla6vZ0jaiY1d1NPM+hNIIQHKIyKER2hGalEpoHHvyscl1eWyy+esWb2LkZ3K9BF
 5fGdFnGtOh4r4azDvx+XZgP7Ssd5lJaA3QcK90aNscFjeH+rMZyPyochUgVtqwYUwo7H
 46PcUR+FClmkG54ra/lU+iXgnzmMnTGW41BDy8+vRudv+f9pfqvGBq+xaga4004t2l5R
 XHsM/4vx4EKp7bXalVGMkvwWdaK5a9rqxUB4l8+DSR8YUlE5aEM+JvrTQmEhYDE2VshZ
 VHAnRpADpbR+sfSeB2ALItc9k8ijlFHS7V5CzQ5jhRmUCb/Da1s7rCUb0P3j132Jnleo
 HkVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798481500; x=1799086300;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/lI4nqnUJLs3a5L/Kh7NxB1s37RLw4gpyGFnWdlfnPE=;
 b=NKYOr7GeO5PR/ofLIGTRni4X38oUoe9O+OpW3klC5+2hd5/6pHCzsJKwLw3FrwEg/P
 nv8wS2NdOjTuZPDcB/vAgR0/MYhCe7iBo5dADcQKBlDflUXpH4dOeAkZvjKc2dn7fstl
 AemmtROEIkeW7thXSgTUWvvfGyI5a66tJCwaPtjgaSGUur9bzvRsyxxHSSa7Zi19qYHw
 zmsTelXrZjAiBbKGPbw4y0wel/MXKjnYcu3/TH0fAQClqHlMrLRmG10iJUbjgLS9I7io
 8+Vbpm3UItyYCSXrFTi/udsyieO8rsqbG0aEQxqTavza2n+yqxoYaAxNlX9+S2f4vbti
 istA==
X-Gm-Message-State: AB4q+uEfw7eaq6phjbaz5jWv9OZG5Fxlq1iXXf7JK6Hw6prSxHuTTfqJ
 ypfocQc/Y1dsYymrvH6L57G6flhYpGSwgWVgSWGS1a5H2AsiWqo2ikhDtNAWc6I2Yst0g/Vt1TU
 iywRB+htNxmSgjUl+fC3/eqrVTVx6oTT38rvFAiS3y9O9RG5XCZdKKpNTByQxSmxH2f8Q
X-Gm-Gg: AZFdTZdIrtdgW9Brqu81Hv3cEibzcSxq980TB2VmFARjJZCWAQP4JT96nB72ct5qEhr
 FgcUPog2Rodxsz/dcUlujp0aDwjOkuMZf7+t2E28GN3/6YtlX+2N1CxFftZoHsLK5H+xxjsTQC0
 WZipKa5LIt59QFKU/iZUzgf7yE4Mo4GEF8S7GsTyHQSiFfuf9j2KskXCCNgVs8n0p+TycE2d2pg
 5RGnHPnBx7C2rY1hwiQwIyEFhoLI7QTxirCfhZ3ZiAxbIuBiUt+9yH6kn6RcpMujv9+dW/Ye+Nh
 9f7oN+NtOFFRlNGsqY89qqeUlOywNpOHiztVOg7ZjS9ZfEXhKy0GQGfL8ifKyX0yK62kG72eklB
 jFSZrB1ub8+nl5NANCb1sk9k/Ukz3h8KI6a6g4W2khnCLjL+RBOsoonD9x0v5URrvzQGQzTpIzZ
 YW7LtDibVpPkqKLs7qaPZeQKvgBL7NiCOuqyUVmpat2w0nCMEbzlz+M6zXcOPUQXBc9NfNaQIMR
 7+Cg8xFwgZZtMs1nqyySr+VWhCUbNVSCpSkUJmm9sQxuueHwbSzCOwib5kqKRvAdXmcECGsE5KB
 cC5xS/wXyRsEDwFBKL4rqmG5qiNsPTt3U26OOVW3ofuAFwRHVKs3D49gnrsbn3ZYBGmsEO7dCIw
 cg+h+IhmKoS3AfaSMr9Z5RuJ0hFGV+kLeHb0NJmeb5TOWEhiuhVyoHv7VNgW5lsDnDkQq1NR8e9
 vvGoY2U3WabJi4JRwwnkwy8FRw/WiLahT2/TLmTlIFs/AqaTpDU8I+d0Yn6JYeaQ==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id
 5b1f17b1804b1-4bdcf8d71damr332441705e9.23.1798481500138; 
 Mon, 28 Dec 2026 10:11:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm871978965e9.2.2026.12.28.10.11.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 10:11:39 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 28 Dec 2026 18:11:38 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?=
 <camilomendoza.dev@outlook.com>, Selva Nair <selva.nair@gmail.com>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: 2575ba2c3329780f774f280871f60664af8e3a24
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d049178b42041ce349d4eccd6fa624d9d4fcca00-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiFCE-000000008Gx-3p9N
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with 'remote SKIP n'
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 camilomendoza.dev@outlook.com, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3714248966792189713=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3714248966792189713==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="busBu4q2xjA="; charset=UTF-8

--busBu4q2xjA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#4) to the change originally cre=
ated by Camilo Andr=C3=A9s Mendoza Pava=2E ( https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2493?usp=3Demail )

The following approvals got outdated and w=
ere removed:
Build-Request+1 by Selva Nair, Code-Review+2 by Selva Nair


C=
hange subject: init: do not overflow the remote index with 'remote SKIP n'
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

init: do not =
overflow the remote index with 'remote SKIP n'

With four remotes, "remote =
SKIP 2" and then "remote SKIP 2147483647" on
the management interface crash=
 the client: the count is added to the
index of the current remote, the sum=
 overflows, and the connection list
is read outside of its bounds=2E The do=
cumentation gives no upper limit
for the count=2E

Do the sum in 64 bits=2E=
 A large count still wraps around the list, and
smaller counts behave as be=
fore=2E

Tested with four remotes and AddressSanitizer=2E "make check" give=
s the
same results with and without the change=2E

Assisted-by: Claude Code=
:claude-opus-5-6
Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Signe=
d-off-by: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Eco=
m>
Acked-by: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit URL: https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2493
Message-Id: <20261227154943=2E30873-1-g=
ert@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026=
1227154943=2E30873-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
---
M src/openvpn/init=2Ec
1 file changed, 4 insert=
ions(+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/93/2493/4

diff --git a/src/openvpn/init=2Ec b/src/openvp=
n/init=2Ec
index a393ccb=2E=2E44137ec 100644
--- a/src/openvpn/init=2Ec
+++=
 b/src/openvpn/init=2Ec
@@ -566,16 +566,17 @@
                  */
 
      =
           c->options=2Eunsuccessful_attempts +=3D advance_count;
-        =
        l->current +=3D advance_count;
 
-                if (l->current >=
=3D l->len)
+                /* 64 bits, because the count can be as large =
as INT_MAX */
+                int64_t next =3D (int64_t)l->current + advan=
ce_count;
+                if (next >=3D l->len)
                 {
-      =
              l->current %=3D l->len;
                     if (++n_cycles >=
=3D 2)
                     {
                         msg(M_FATAL, "No usa=
ble connection profiles are present");
                     }
             =
    }
+                l->current =3D (int)(next % l->len);
             }
=
         }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2493?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: new=
patchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia=
a4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit-Change-Number: 2493
Gerrit-P=
atchSet: 4
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Ed=
ev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-CC: openvpn=
-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--busBu4q2xjA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #4</strong> to the change originally created by Cami=
lo Andr=C3=A9s Mendoza Pava=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2493?usp=3Demail">View Change</a></p><p>The following appro=
vals got outdated and were removed:
Build-Request+1 by Selva Nair, Code-Rev=
iew+2 by Selva Nair</p><pre class=3D"blocks" style=3D"font-family: monospac=
e,monospace; white-space: pre-wrap;">init: do not overflow the remote index=
 with &#39;remote SKIP n&#39;<br><br>With four remotes, &quot;remote SKIP 2=
&quot; and then &quot;remote SKIP 2147483647&quot; on<br>the management int=
erface crash the client: the count is added to the<br>index of the current =
remote, the sum overflows, and the connection list<br>is read outside of it=
s bounds=2E The documentation gives no upper limit<br>for the count=2E<br><=
br>Do the sum in 64 bits=2E A large count still wraps around the list, and<=
br>smaller counts behave as before=2E<br><br>Tested with four remotes and A=
ddressSanitizer=2E &quot;make check&quot; gives the<br>same results with an=
d without the change=2E<br><br>Assisted-by: Claude Code:claude-opus-5-6<br>=
Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119<br>Signed-off-by: Cami=
lo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt;<br>Ac=
ked-by: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt;<br>Gerrit URL: https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493<br>Message-Id: &lt;20261227154943=
=2E30873-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/=
openvpn-devel/20261227154943=2E30873-1-gert@greenie=2Emuc=2Ede<br>Signed-of=
f-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/=
init=2Ec<br>1 file changed, 4 insertions(+), 3 deletions(-)<br><br></pre><p=
re class=3D"blocks" style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/change=
s/93/2493/4</pre><pre style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;"><span>diff --git a/src/openvpn/init=2Ec b/src/openvpn/init=2E=
c</span><br><span>index a393ccb=2E=2E44137ec 100644</span><br><span>--- a/s=
rc/openvpn/init=2Ec</span><br><span>+++ b/src/openvpn/init=2Ec</span><br><s=
pan>@@ -566,16 +566,17 @@</span><br><span>                  */</span><br><s=
pan> </span><br><span>                 c-&gt;options=2Eunsuccessful_attempt=
s +=3D advance_count;</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                l-&gt;current +=3D advance_count;</span><br><span> </span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                if (l-&gt;cur=
rent &gt;=3D l-&gt;len)</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                /* 64 bits, because the count can be as large as INT_MA=
X */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 int64_t next =3D (int64_t)l-&gt;current + advance_count;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                if (next &gt;=3D l-&g=
t;len)</span><br><span>                 {</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                    l-&gt;current %=3D l-&gt;len;</span=
><br><span>                     if (++n_cycles &gt;=3D 2)</span><br><span> =
                    {</span><br><span>                         msg(M_FATAL,=
 &quot;No usable connection profiles are present&quot;);</span><br><span>  =
                   }</span><br><span>                 }</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+                l-&gt;current =3D (int)=
(next % l-&gt;len);</span><br><span>             }</span><br><span>        =
 }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2493?usp=3Demail">change 2493</a>=2E To unsubscribe, or for=
 help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http:/=
/schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"=
http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=3D"name" c=
ontent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-M=
essageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project:=
 openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<=
div style=3D"display:none"> Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb=
8825f8fdd119 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2493=
 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=
=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilo=
mendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--busBu4q2xjA=--


--===============3714248966792189713==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3714248966792189713==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3714248966792189713==--

