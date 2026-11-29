Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E884606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 16:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RXZZJ2YL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HiOZRKDW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tu7ItgSl;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=c9cN4c5T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3fspuYsB/JbRWbmKDZ2lTFs4yYx7iiXaZIACDCrE+bc=; b=RXZZJ2YL9jeiJM6wdgwwsXeFXD
	YzKiMjpsHGYzkgs7aFGCnojFJVGoDOSyxwDwPINk6jHi5nFCBRCTiehR5jVa3zQQnyD2FdDKxsz5r
	oFsTIgEvi3U0jKzGRRgz67b469Uvobu/DLGPN8LYfFHEKQIajk6er1mBv0yjq9yYQyks=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXiCP-000000004sL-0LBc;
	Sun, 29 Nov 2026 16:56:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXiCN-000000004sB-1dMX
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:56:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pHK2NDu+EKm9Kye6sczpIxqr2XXB/l+pqw2SgfHQR9U=; b=HiOZRKDWBaQ4El1ml4OdBx38MK
 Y9//AJi1Rd60C2N5jDf0d4Ii7Baorx4/9qO0uyjQol+i6eDZ523MzKJ9a14oHaYQEXO+GktZXqDtq
 5gDBuW25D5znlItB2zZ1pTJx1DN3I9G3lQ0llfIOh8M2Mpt9bd6ZWEQMC/EBjFm8NQ44=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pHK2NDu+EKm9Kye6sczpIxqr2XXB/l+pqw2SgfHQR9U=; b=Tu7ItgSlbLrL4RGiESCNQRbpV2
 vAAH4GAwqkNA9qwtkchmRCTq2BSuDzUipDcgQcg316yF2UJUsfOeuGq+8kdrXFK9pmLJhvHEhfbAX
 4cVYedY9e7Yu4Nw5pJhFs41QZg/Uzz5tq4rB0tXb7rDvnwtJbyYttbiiFAejMEYkwlZw=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXiCL-000000004IZ-48kx for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 16:56:23 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso294003f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 08:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795971375; x=1796576175; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pHK2NDu+EKm9Kye6sczpIxqr2XXB/l+pqw2SgfHQR9U=;
 b=c9cN4c5TL9ypZMdjZ1QFf2IuWcnw/Qww8ktp9fP6NKFb3HojkCnADJClfiIyailpmA
 syRzU5lsiyGvAz3ozLfpO29qmBuLkPtp6YFHV3kDVEP7pwWI3xvupdOl9Bwz9wROFH+x
 bSgUNapYXGMHQkp3fvo+p8apVn/RMERt6tprHtyJQpZD7sT+PpDQckIZv/5HQZBT7udu
 ej9cFnjEdLmS83EghCzPnUYszfa0mz99XglBD07edlCaLUF4YI7UMG0lX3t9yNBQh5j8
 Ivn8i5A+nGcVwMGM33r6aehGHCbrLA7nz8dwNCmEuLSwtst3JwE0kBkYD7tkg40BwrF7
 dSvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795971375; x=1796576175;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pHK2NDu+EKm9Kye6sczpIxqr2XXB/l+pqw2SgfHQR9U=;
 b=GbmKqktjJ/f4DmMRu8EDwGwT5iE26oI3LVoe+7a60dvmtHvLsqNBKTcXNJnAI6GM64
 IyMaIhFaHWXGHbpkkxNRgSrmSE4QZ3Eh+vKw1/kBvYSCUr4aVRhmBTGGOeuh3kXk64EF
 WoKzRaSfPdB11EBQlMzTGSWb88IrrMawGjDKYal8zepp36pfrCISHRPJNzTwZVgFAKKF
 KRjw9KV0lBCTsAK0SGjsviY0yL/ZVEo6nEojw5QcXUxgIMQPMi4R7KiREFmJh/zsqvCP
 hzLWKWOEY23PCLmpaKyH1mxNi86hJKEkXx81/F1xAlL+HXWFwem+8iXtk9qQbOuEg7fW
 PL5w==
X-Forwarded-Encrypted: i=1;
 AL+hErHJUkvLIdMHaVgZB+WHuOLsbsXrkHrX1HYXqZ9Q/fn96JsRjYHT11yiImP/JYILrZp8xP7gFMafCkRKsNyE@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8n5VjQABKS8oiyG4LsPG/XA0JFEM6nSUs5L0ce6KfRwS3TUVV+
 Uki7i8mOEX5xtyaPGxUG/2RGvwwCa2/6VJ6RzXBl/2ZtAp97cAI8r6nuI0Yzs57D8/mNUrCUBha
 bQFsS/bEPRjwPViCuXb2t6rYGTZFQD4h535VMgW5UzAnXLafBmKhcsw77mWCpvtwqRvXW/D9+JI
 qvevr0hw==
X-Gm-Gg: AZFdTZdF+BbmUVj2aX1sZHvXptOHYq6LeuA7Ra/UJp54OlIPE65MzRt4qeVox+X2VN2
 wfNRQSlRw7XTFDrZfjSK3rD0h8Z+y/9mg1/ihTgsf1d07j+WafAxu+HXY298CdopxhomECrmfbR
 3NossWjCUa+5AY7SRy2MiPq5Py0fL/2wKzU/sjY38hO70eGFKfoWgDorboCeZ09Z+sGfVY/JnOE
 A0922pgKmUL8wTfMke0lEn7JGsEJDl6q9nnLHH42F4Z8wZ/S4PWtd4U2gZHWIPrNa2nCsC3NZIE
 cYb9q+qUAGtSOxIlGR+4Kos1YujRVEBnqWv5aVFDVq1YOfzuXhNDile9Vxf9M/fTgv1L2Xwu6Au
 yQo59pJi/x87zPEkW1zf3ofmqj4Ti3yNV7Lk45r6B4mvU1PQM+r3GDaiHVqIvIPu3m3L44tOd3d
 a5SnqjL00csfdpze7P6d6w25gqVcBUrhgk/+rAn9Q32L+rzLM6Brc9LUih6SZhyvKG30DOu7ovH
 gauDE8gDovOKzdyOlVkQfdUk555Woxt9iklrSoh9TOUIqJuUDfrlVWKscYY7zBAKBg2YYg5sKZx
 Araio/6kgctMudk0eYsrUSM8EA44ipZhNOjv+giDECqqmmuEcAUeqR/gsZBa8B1iBohC/BfEE2w
 j8Y3rW9B8TVulzglksaeHHn3H2ZBbNR4PSThNt/KJsEDH8AvIBWbGEeqqvNoDJcTNFh5aJ25wa+
 1Y5caIlyhuXgkNykyzifOFDnfPmRi+1+cqvZcA
X-Received: by 2002:a5d:64ef:0:b0:4a7:5eea:fd1b with SMTP id
 ffacd0b85a97d-4abb954dafcmr59577759f8f.49.1795971375326; 
 Sun, 29 Nov 2026 08:56:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf685asm61285275f8f.20.2026.11.29.08.56.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 08:56:15 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 16:56:14 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ib7c79652a694313fa398852353bd1719f6ce7634
X-Gerrit-Change-Number: 2361
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2361?usp=email>
X-Gerrit-Commit: 189fc28e7c86cc4620746b1e95bad5119fb3cb55
In-Reply-To: <gerrit.1795790419000.Ib7c79652a694313fa398852353bd1719f6ce7634@gerrit.openvpn.net>
References: <gerrit.1795790419000.Ib7c79652a694313fa398852353bd1719f6ce7634@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzkwNDE5MDAwLkliN2M3OTY1MmE2OTQzMTNmYTM5ODg1MjM1M2JkMTcxOWY2Y2U3NjM0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ec74be74ba2857fd1472d9086255687edd62afa0-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXiCL-000000004IZ-48kx
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnmsica: don't
 reuse the freed adapter address list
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
Content-Type: multipart/mixed; boundary="===============3008951305651224546=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3008951305651224546==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ghutEExBjvw="; charset=UTF-8

--ghutEExBjvw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2361?usp=3Demail )

Change subject: openvpnmsica: don't reuse t=
he freed adapter address list
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

openvpnmsica: don't reuse the freed adapter address list

=
If GetAdaptersAddresses() overflowed on both attempts, find_adapters()
free=
d the buffer, then walked and freed it again=2E Fail instead=2E

Change-Id:=
 Ib7c79652a694313fa398852353bd1719f6ce7634
Signed-off-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2Ecom=
>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2361
Message-Id: <=
20261127181255=2E25132-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-a=
rchive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42095=2Ehtml
Signed=
-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpnmsica/open=
vpnmsica=2Ec
1 file changed, 7 insertions(+), 0 deletions(-)




diff --git=
 a/src/openvpnmsica/openvpnmsica=2Ec b/src/openvpnmsica/openvpnmsica=2Ec
in=
dex d2fd9af=2E=2E0ae8992 100644
--- a/src/openvpnmsica/openvpnmsica=2Ec
+++=
 b/src/openvpnmsica/openvpnmsica=2Ec
@@ -183,6 +183,7 @@
         }
 
     =
    free(pAdapterAdresses);
+        pAdapterAdresses =3D NULL;
         if=
 (ulResult !=3D ERROR_BUFFER_OVERFLOW)
         {
             /* MSDN does=
 not mention GetAdaptersAddresses() to set GetLastError()=2E
@@ -193,6 +194=
,12 @@
             goto cleanup_pAdapterList;
         }
     }
+    if (p=
AdapterAdresses =3D=3D NULL)
+    {
+        msg(M_NONFATAL, "%s: GetAdapte=
rsAddresses() kept overflowing", __FUNCTION__);
+        uiResult =3D ERROR=
_BUFFER_OVERFLOW;
+        goto cleanup_pAdapterList;
+    }
 
     /* Coun=
t adapters=2E */
     size_t adapter_count =3D 0;

-- 
To view, visit https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2361?usp=3Demail
To unsubscribe, or f=
or help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Bra=
nch: master
Gerrit-Change-Id: Ib7c79652a694313fa398852353bd1719f6ce7634
Ger=
rit-Change-Number: 2361
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojoca=
ru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2=
549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--ghutEExBjvw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2361?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpnmsica: don&#39;t reuse the =
freed adapter address list<br><br>If GetAdaptersAddresses() overflowed on b=
oth attempts, find_adapters()<br>freed the buffer, then walked and freed it=
 again=2E Fail instead=2E<br><br>Change-Id: Ib7c79652a694313fa398852353bd17=
19f6ce7634<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<=
br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit UR=
L: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2361<br>Message-Id: &lt;20261=
127181255=2E25132-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-=
archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42095=2Ehtml<br>Si=
gned-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/o=
penvpnmsica/openvpnmsica=2Ec<br>1 file changed, 7 insertions(+), 0 deletion=
s(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/src/openvpnmsica/openvpnmsica=2Ec b/src/=
openvpnmsica/openvpnmsica=2Ec</span><br><span>index d2fd9af=2E=2E0ae8992 10=
0644</span><br><span>--- a/src/openvpnmsica/openvpnmsica=2Ec</span><br><spa=
n>+++ b/src/openvpnmsica/openvpnmsica=2Ec</span><br><span>@@ -183,6 +183,7 =
@@</span><br><span>         }</span><br><span> </span><br><span>         fr=
ee(pAdapterAdresses);</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+        pAdapterAdresses =3D NULL;</span><br><span>         if (ulResult =
!=3D ERROR_BUFFER_OVERFLOW)</span><br><span>         {</span><br><span>    =
         /* MSDN does not mention GetAdaptersAddresses() to set GetLastErro=
r()=2E</span><br><span>@@ -193,6 +194,12 @@</span><br><span>             go=
to cleanup_pAdapterList;</span><br><span>         }</span><br><span>     }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (pAdapterAdre=
sses =3D=3D NULL)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_NO=
NFATAL, &quot;%s: GetAdaptersAddresses() kept overflowing&quot;, __FUNCTION=
__);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        uiResul=
t =3D ERROR_BUFFER_OVERFLOW;</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        goto cleanup_pAdapterList;</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    }</span><br><span> </span><br><span>     /* Cou=
nt adapters=2E */</span><br><span>     size_t adapter_count =3D 0;</span><b=
r></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2361?usp=3Demail">change 2361</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2361?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 merged </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: Ib7c79652a694313fa398852353bd1719f6ce7634 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2361 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none">=
 Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>

</body></html>
--ghutEExBjvw=--


--===============3008951305651224546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3008951305651224546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3008951305651224546==--

