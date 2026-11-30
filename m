Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7DB606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=N5rRwCNR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=V+09E10/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jdEho3/u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=bEf9q8Jc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GNnKxvz6XQdOV7khtdONRC2jQjdWWIrHWd3EgJlvpz4=; b=N5rRwCNRfAf38hxulLgJdVpwPS
	vYDGYN6rhJv41P2iq8b1OB3T1OvNnC/5PsqpdkcLYmNWYIhmWWai6MVz72C07ErpZhqHqbkt4WTTq
	0VL/8Hf5BuHped1e8VhCjK91u2ffK7WuRw+aJwAr9SbMfTCWF/NK4RzQ9okpk+dgCHik=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxNs-000000000mr-3ymL;
	Mon, 30 Nov 2026 09:09:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxNq-000000000m1-3RGi
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:09:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I8amfn3ZVvArUxtrQ7W26qGLf4bJ9dlNsv3T7ybixh0=; b=V+09E10/M2gNMBOTXEZ0E6s9Yx
 3pEBZXhaChHZgPhZ1AlqWx8vGXguZYb+R7li7Z0zY3rATLAAX4Dj9fjIpdg1FD2KYGWdOkWsb4DVk
 CKY6uNzgOnnyk+Yy4rJOy4Gxl1/1AjNza09DyyWMmcULPro1WDBs+DMdoIG7FVh7723k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I8amfn3ZVvArUxtrQ7W26qGLf4bJ9dlNsv3T7ybixh0=; b=jdEho3/u6U0bBVISYbyUOFq4uh
 vLCMjGOg9hQVUQoPPKMGmzyGnVTfoppM9yhSTK/ak6Z7e9OMTqQgvHPjQ7YTnjZIqNXyDWhuUqndX
 +YwLVyT3Fg1Y9y+afbDR8+jja/SlijEeRl4NdeOaWjKT4a2j2FC9V+TNGQIw0fMCv1bE=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxNn-000000006Bl-3f7J for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:09:14 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4ac95761c85so78579265e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796029745; x=1796634545; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=I8amfn3ZVvArUxtrQ7W26qGLf4bJ9dlNsv3T7ybixh0=;
 b=bEf9q8Jc4bgPXSon8LDxDaIbkw4dTpqwo69TuwL+kHLgf3hEtH1uk4TEh12KrihBPI
 MIxg9Q7vc+6h03HScD91MVmk+0GADxfRhQ+fOBrT08XPb0mav6W+Fsn+2QnvDrIwqvCo
 qJmSfkasiOEbc+7qD61h6FS5chWalH7jZE5I7rcVzj3K7Mo8nLQpnJXzoABh9uURhrZI
 X5xqAuJnRRvEfWd+Mk9KbeJQ+xE8GIArfCy0WPPvldcSpY1LX2672tJj3Vb/s3dWQuPd
 Gs97+X07YQUwL/WfPhYhrEGhQaFkcU7TdlKyY9lbdrYcN35fwjKRfofvOZ3JbJiNQcZY
 vleA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796029745; x=1796634545;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I8amfn3ZVvArUxtrQ7W26qGLf4bJ9dlNsv3T7ybixh0=;
 b=2UO5wXkuvtZtaZQrL7SesH0WqvHOyx7IQoz0Fk5qVsn/ezkJK6Z4/R4WPZ1Cm5Etxs
 dlAV7K2qBaWm1NEhoMayZZdtkPZ8ahOBmlz7G2uuQJAtbUkW9m55tqehiQHX11R70zow
 n5VIPJ8R0k9MeKNzOzeYE6Hr9Xc1hiAYxDhl1TKg1JCzJxOwNhzkimjBEd7/kuRXY/xc
 ie22eO4a0gDx2+D7QEHzTFY3dPSyOdhBRLnC2cjOyoLKDXy+GyRqkPwG1cAR+8Pi2Hic
 WR/NImNGidpPrK/vrYKPp627fN9+qbXGIWOtHYCH2An91wyvkE538sO+AWAY9mRK09+T
 jGzw==
X-Forwarded-Encrypted: i=1;
 AL+hErE5waVz+W18/FlZbCoyI1xeavL8fVmxLx8cloWZeOPw/Ovb99aFT5Ig9934+bMjqlfXoKm2aV0Z9cM2Nj/C@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+NdTzInk2TfO56qE1JGkuQvk74b3Ib6i7RqFaoC63cY8puvrTu
 cDr1+qv6H1NF2V04AZiEOOdHw+u+0cIlDL5+wiKUVatUhOtGffmuNaeCtDx9/C6Vuc/gspZELq1
 lqLiRAyaOj/kr1ZUYnv/solanLYzJeAEg4+bkz/FefuZ8FvHTGUPlQcD1/yN1brNStkKg
X-Gm-Gg: AZFdTZfioOizVoly8r3S0rWxRuTI25kPD9Qq/NeAlgbdgYcwQ7C9op30LfulOL9hiWo
 CK5AqSKYTovxplA2oimEB+m1eg6FBW2asfqmuihGaI5xBQcqDcla5aAILgxDsnKoChaNcDQTPcc
 BCyPB4OXveHAJii9sEka3lCdz2+seeRmUJ++QtXm7mENacVdCBdtmtUP5HPMuWFNBblBWBf3+D5
 WUxRvRsJhpVh5nrBpEQuua1pDjOgzCARFqztLioQ4s6ZLayqQ/wOlHgzSjv8V+TtHlVi8vONllk
 oDFGOn5dfHQBNQyT94F1+62nhSwXi0tMecwbNRNEvhxcKNQou8aAb0S1tqDVPaLXVf0+KUa1pcX
 DdlYJ+HPOMNNm06fxRGLG2w2QKgP2EwWhYUm+5FIk9yAJSi1yyTiRpWqjDduiCBW81k7exy1z29
 5jcafe0yENLHg/UqPRq6AEWv71LAuIPLuKhFej3xyQePimg4O85t44hco4XFtzMaPGvEauIf8/v
 7QdsVlrjnELcetL4X9CM5ZJh59pD/UBc3AeAybrAtY/0jXDk+EPFe/t+g2ZPBfEcv3I2VHkdpI/
 1A0sBUYtfLbauxBcjx6T2eLoWR/miJtzZH3SHwx3w2W0ioEYqyn8efAbrbjp54+l7pbVpbqx7ns
 D4YrYaWANm3TZWE4qMAAO0SY+FkY52XMIXk8yZZL/fqDe6lZsRrHA6DaN15bO31L7/IkZJHkHK0
 XeRPllwnOQY5PYC4XrWg9dfn6PSkZ6M9Snnoto
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id
 5b1f17b1804b1-4bb88785d24mr642756805e9.0.1796029744907; 
 Mon, 30 Nov 2026 01:09:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1435895285e9.14.2026.11.30.01.09.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:09:04 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:09:03 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id346f35f6ce371b177af7454cd73d3eeccb8ed6c
X-Gerrit-Change-Number: 2235
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2235?usp=email>
X-Gerrit-Commit: 1da95a93ca25b1e79fad7c126685ad9263a7bd6f
In-Reply-To: <gerrit.1795207472000.Id346f35f6ce371b177af7454cd73d3eeccb8ed6c@gerrit.openvpn.net>
References: <gerrit.1795207472000.Id346f35f6ce371b177af7454cd73d3eeccb8ed6c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MjA3NDcyMDAwLklkMzQ2ZjM1ZjZjZTM3MWIxNzdhZjc0NTRjZDczZDNlZWNjYjhlZDZjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <eadf3c356c0a27f6452da8b10fffaab7b703037d-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXxNn-000000006Bl-3f7J
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: keep
 NRPT exclude data if one address family fails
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8375229021061245486=="
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8375229021061245486==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="QNih/olMWro="; charset=UTF-8

--QNih/olMWro=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2235?usp=3Demail )

Change subject: openvpnserv: keep NRPT excl=
ude data if one address family fails
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

openvpnserv: keep NRPT exclude data if one addres=
s family fails

GetNrptExcludeData() skipped an interface completely if rea=
ding its
IPv4 or IPv6 name servers error'd, even if the other address famil=
y
had servers=2E

Use the name servers that could be read instead=2E

Chang=
e-Id: Id346f35f6ce371b177af7454cd73d3eeccb8ed6c
Signed-off-by: Heiko Hund <=
heiko@ist=2Eeigentlich=2Enet>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235
Message-Id=
: <20261121094701=2E28638-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Emai=
l-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41754=2Ehtml
Sig=
ned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpnserv/in=
teractive=2Ec
1 file changed, 20 insertions(+), 14 deletions(-)




diff --=
git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec
ind=
ex 5133544=2E=2E240aeaf 100644
--- a/src/openvpnserv/interactive=2Ec
+++ b/=
src/openvpnserv/interactive=2Ec
@@ -2553,11 +2553,15 @@
         /* Get the=
 IPv4 DNS servers */
         DWORD v4_addrs_size =3D sizeof(data[0]=2Eaddr=
esses);
         err =3D GetItfDnsServersV4(v4_itf, data[i]=2Eaddresses, &v=
4_addrs_size);
-        if (err && err !=3D ERROR_FILE_NOT_FOUND)
+        =
if (err)
         {
-            MsgToEventLog(M_SYSERR, L"%S: could not re=
ad interface %s v4 name servers (%ld)",
-                          __func__=
, itf_guid, err);
-            goto next_itf;
+            if (err !=3D ERR=
OR_FILE_NOT_FOUND)
+            {
+                MsgToEventLog(M_SYSERR, =
L"%S: could not read interface %s v4 name servers (%ld)",
+                =
              __func__, itf_guid, err);
+            }
+            data[i]=
=2Eaddresses[0] =3D '\0';
+            v4_addrs_size =3D 0;
         }
 
  =
       /* Get the IPv6 DNS servers, if there's space left */
@@ -2566,19 +2=
570,21 @@
         if (v6_addrs_size > NRPT_ADDR_SIZE)
         {
         =
    HKEY v6_itf;
-            if (RegOpenKeyExW(v6_itfs, itf_guid, 0, KEY_R=
EAD, &v6_itf) !=3D NO_ERROR)
+            err =3D RegOpenKeyExW(v6_itfs, it=
f_guid, 0, KEY_READ, &v6_itf);
+            if (!err)
             {
-     =
           MsgToEventLog(M_SYSERR, L"%S: could not open interface %s v6 reg=
istry key",
-                              __func__, itf_guid);
-          =
      goto next_itf;
+                err =3D GetItfDnsServersV6(v6_itf, v6=
_addrs, &v6_addrs_size);
+                RegCloseKey(v6_itf);
            =
 }
-            err =3D GetItfDnsServersV6(v6_itf, v6_addrs, &v6_addrs_size=
);
-            RegCloseKey(v6_itf);
-            if (err && err !=3D ERROR=
_FILE_NOT_FOUND)
+            if (err)
             {
-                MsgT=
oEventLog(M_SYSERR, L"%S: could not read interface %s v6 name servers (%ld)=
",
-                              __func__, itf_guid, err);
-              =
  goto next_itf;
+                if (err !=3D ERROR_FILE_NOT_FOUND)
+     =
           {
+                    MsgToEventLog(M_SYSERR, L"%S: could not r=
ead interface %s v6 name servers (%ld)",
+                                 =
 __func__, itf_guid, err);
+                }
+                v6_addrs[0] =
=3D '\0';
+                v6_addrs_size =3D 0;
             }
            =
 if (v4_addrs_size && v6_addrs_size)
             {

-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-B=
ranch: master
Gerrit-Change-Id: Id346f35f6ce371b177af7454cd73d3eeccb8ed6c
G=
errit-Change-Number: 2235
Gerrit-PatchSet: 3
Gerrit-Owner: Heiko Hund <heik=
o@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--QNih/olMWro=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2235?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpnserv: keep NRPT exclude dat=
a if one address family fails<br><br>GetNrptExcludeData() skipped an interf=
ace completely if reading its<br>IPv4 or IPv6 name servers error&#39;d, eve=
n if the other address family<br>had servers=2E<br><br>Use the name servers=
 that could be read instead=2E<br><br>Change-Id: Id346f35f6ce371b177af7454c=
d73d3eeccb8ed6c<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2En=
et&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235<br>Message-Id: &lt;20=
261121094701=2E28638-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Ema=
il-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41754=2Ehtml<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M sr=
c/openvpnserv/interactive=2Ec<br>1 file changed, 20 insertions(+), 14 delet=
ions(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/src/openvpnserv/interactive=2Ec b/src=
/openvpnserv/interactive=2Ec</span><br><span>index 5133544=2E=2E240aeaf 100=
644</span><br><span>--- a/src/openvpnserv/interactive=2Ec</span><br><span>+=
++ b/src/openvpnserv/interactive=2Ec</span><br><span>@@ -2553,11 +2553,15 @=
@</span><br><span>         /* Get the IPv4 DNS servers */</span><br><span> =
        DWORD v4_addrs_size =3D sizeof(data[0]=2Eaddresses);</span><br><spa=
n>         err =3D GetItfDnsServersV4(v4_itf, data[i]=2Eaddresses, &amp;v4_=
addrs_size);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        i=
f (err &amp;&amp; err !=3D ERROR_FILE_NOT_FOUND)</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        if (err)</span><br><span>         {</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            MsgToEventLo=
g(M_SYSERR, L&quot;%S: could not read interface %s v4 name servers (%ld)&qu=
ot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                 =
         __func__, itf_guid, err);</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-            goto next_itf;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+            if (err !=3D ERROR_FILE_NOT_FOUND)</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+            {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                MsgToEventLog(M_SY=
SERR, L&quot;%S: could not read interface %s v4 name servers (%ld)&quot;,</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+                     =
         __func__, itf_guid, err);</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+            }</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+            data[i]=2Eaddresses[0] =3D &#39;\0&#39;;</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+            v4_addrs_size =3D 0;<=
/span><br><span>         }</span><br><span> </span><br><span>         /* Ge=
t the IPv6 DNS servers, if there&#39;s space left */</span><br><span>@@ -25=
66,19 +2570,21 @@</span><br><span>         if (v6_addrs_size &gt; NRPT_ADDR=
_SIZE)</span><br><span>         {</span><br><span>             HKEY v6_itf;=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (RegOp=
enKeyExW(v6_itfs, itf_guid, 0, KEY_READ, &amp;v6_itf) !=3D NO_ERROR)</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+            err =3D RegOpe=
nKeyExW(v6_itfs, itf_guid, 0, KEY_READ, &amp;v6_itf);</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            if (!err)</span><br><span>   =
          {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
      MsgToEventLog(M_SYSERR, L&quot;%S: could not open interface %s v6 reg=
istry key&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
                         __func__, itf_guid);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                goto next_itf;</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+                err =3D GetItfDnsServers=
V6(v6_itf, v6_addrs, &amp;v6_addrs_size);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+                RegCloseKey(v6_itf);</span><br><span>=
             }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
     err =3D GetItfDnsServersV6(v6_itf, v6_addrs, &amp;v6_addrs_size);</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            RegCloseKey(v6=
_itf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if =
(err &amp;&amp; err !=3D ERROR_FILE_NOT_FOUND)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+            if (err)</span><br><span>           =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                Ms=
gToEventLog(M_SYSERR, L&quot;%S: could not read interface %s v6 name server=
s (%ld)&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
                       __func__, itf_guid, err);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                goto next_itf;</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+                if (err !=3D ERROR_FI=
LE_NOT_FOUND)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
            MsgToEventLog(M_SYSERR, L&quot;%S: could not read interface %s =
v6 name servers (%ld)&quot;,</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+                                  __func__, itf_guid, err);</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+                }</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                v6_addrs[0] =
=3D &#39;\0&#39;;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
              v6_addrs_size =3D 0;</span><br><span>             }</span><br=
><span>             if (v4_addrs_size &amp;&amp; v6_addrs_size)</span><br><=
span>             {</span><br></pre><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2235?usp=3Demail">change 2235</a>=2E To un=
subscribe, or for help writing mail filters, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope i=
temtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"act=
ion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2235?usp=3Demail"/><meta it=
emprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displa=
y:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: Id346f35f6ce371b1=
77af7454cd73d3eeccb8ed6c </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2235 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigen=
tlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@=
lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--QNih/olMWro=--


--===============8375229021061245486==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8375229021061245486==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8375229021061245486==--

