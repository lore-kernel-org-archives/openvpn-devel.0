Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBA3606A32D
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jo8VPUi2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SX/I7Hl0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=AhC+5Gx+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SloiIfOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LDgcO8tGnEkrIpnosBrOfBjYK8AmTKOQ90v5tWZSwT8=; b=jo8VPUi2mGMerN7dvB6BjjqXHH
	lIWM7EcjZXt/JzzcEIzi9D4Wxu/5AIamWOp3w05VRg8NoV+WO6uB1CcoSnp6GeXQt8SqLfVnQsSxC
	Ed0x7e1wGgx1EHUanIsRAPm+Sx1peJyvMPjjE2lwqGgq+FztcUPe1iqv/vYuZ5DxrtSU=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeceg-000000003Ub-3xsK;
	Fri, 18 Dec 2026 18:26:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xecee-000000003UU-1nTx
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:26:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GMzt7cYHsIwIEHmfShHQMwpwTTyI2PB5fNaM3CRewxg=; b=SX/I7Hl02/nwSA8MZVw3f7EygI
 NBV5Ltf2i3WnWN5C9yKEVg1Lx5kbneqtrP34zEkeNi1vIZCQErO2HY/+/Lata96H4+WiTr18h6szm
 eFg386k3heJZ5Nj4yTqkQZyeUfvtWkp56fBM/OKV/kuO9wMsLx0sWvK+QeFmxfJ7ze/g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=GMzt7cYHsIwIEHmfShHQMwpwTTyI2PB5fNaM3CRewxg=; b=AhC+5Gx+IMu+s7BjNZNYGWgnfm
 rxtrlU5xjVSbpvLrHJIjPhTDfHRdLsyLwsK9AHluU0pD+AgtA3xW7uLsOUNYADgtTSP4e96WfWriV
 lPqrcjt7ZMetn38hO/Xm0OkTfjlvwVBfqR3CfW3e+s9nmQm8m52R5DpiyrbJjtJhcHF8=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xecec-000000003Se-1M8Y for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:26:07 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so16895975e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 10:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797618360; x=1798223160; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GMzt7cYHsIwIEHmfShHQMwpwTTyI2PB5fNaM3CRewxg=;
 b=SloiIfOTOZRorUZQ3BKGCnZeBuNL/exBaF6o+f4XXBR2+PQuwvFJDzHdA6CItrQzYV
 2XRStPHKDUxe7f7HOSyoj5dsCOQeC1my+ndIx3ZPQrFeI9ohefmt4UILA/RHVkAMKHZP
 e2miuexzhBtARaLvgHmM4iYcmDfPqbirSV1s3rGMLR8w4u/VgN+xXVI5xutmRCdE2TPf
 NOpFqkMikgxUsrTPHU0wL99Z8d2CaTtnKY4IrTrLVx1wY/GQuu70O0EazH0IwqPfWJ8f
 srOxJUORa/qU6ypo538qYt32+Fghbx8DnTwzYm9ts4lIN/pl/yVqpn889cvxS5SGVN10
 ax7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618360; x=1798223160;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GMzt7cYHsIwIEHmfShHQMwpwTTyI2PB5fNaM3CRewxg=;
 b=lgwaKu6oLO1oCkaI+tM87Sd6Wzoam2Yp61tAYTEhLXc4HL4/zAbYm0RpoITB8dxXu0
 QTfuhrAzjtfWq3FTTonbxvafUzva3VbBUT9+tGG/DMGDOrcIrSdIbL60ZFW6FnT3c3Ya
 xLAYYGhUpclI7izHbnV1i9Mz4voPUGkEw4GbdmAQ0RpLuDe4RSheYhlIxElbeTG5kG1v
 fEfzfrbbI90EJVFvevkPkUQOLbBm3H/ZEmS6s+vCzZk70+GO82aqxaKRLvkYLNvjCicz
 tmhzFczN4LByMGsj9NR9GXmxVMbV/ZJF/uIa+6WzDUpp9fm3r3jhYIS9KrWXKYSG9ap6
 XySQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGUxb+iNJ8069m0UGRdhCtnBLUmxhVbG4I8hl/2jZ1CAWqLX8PbNsmxBJEwXEuetA5QDNRe9gzts8qCEbwU@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFXXIgvBNVdaufxPOvvZdkscmnfPkUhtzk6hnKeuf9qIfHv1yga
 8Su8JVc1QOD3XcREgR/LWw8Dlge5jDfYua1x5br6/HSTrHsB0FwfB6LdeEi1dPTpg+aPfw9efji
 V6R9erAf71hF/kkfYB59szH7dP8YXHbPKjOWlDpjH5vr7y2FskPTsDvlaLi4ZWHUktJ8dErViAW
 TITrYz7w==
X-Gm-Gg: AZFdTZcNZ9UOgVOyJKIFSZfJiyJ2A2VPeaXAw2Md7fjsyGx7V6iLK7NKpnAoUgPIonr
 iV7N4a1jjhy+6aOionvebR/eAXC3AxW/r/hO3bUQKD4dQX95T5lXLthtqaYaItzBIZP+/lGs/N1
 XiNVavvczt7nEwWEaWXiu2Rf1LvEa/Y2hmr+UVI6r2Qm52eitsukgzpx+P+CmWKhoeGFYivX+R2
 6GG6wY2w3dUtFBBxvTlLtsGSOvZkHLGg8bx4xIoyaYFjPbpI+bjyY3hnk/JugZyvWSOLuRfzI1t
 790i47guuIZ4x/vugTM2baARN1UZTCbMfzIQTnMu6xWqkWEoF6KwekTrA+oSdfXukjFYDgJpwmS
 nBZhIS7HgMAr6CcEcXkguYISDJ+l6TwwyggaPMNRTtgSvHkgLWRxbPOtwsVZ5l56EoSN8GceUuR
 KhWgN4Yog1TNy04KuMZKkeGE/yhhh1DI9pJLAo5DaCLpCPzju04YK3tC9J2ZNd9XEjCrnmCDUlt
 DgFq9pOHXe8bhfEF7DJqZxazBK0SQg173IP3/UOGiJ1g0A/zcowYs/Po9hmRbymU68UnvZOKzKq
 7jVWrLHRMWno7uZneC+4l1/Ghvu3RrnjzBGaMXzex30zt2YiBvEDIwF6lhhNfe3jFRrLW3DWo82
 ToZ55xpRpU/pdPX90iY0gSiSBfImF595AeKMsTVnb5w2ZnYpNnc9jZYp3d70srX8pl0bYZRL+Ex
 cOGjDGdMW0jPIT0mCsU4Wx+DB5iT/aXmbc0XJ/AQ==
X-Received: by 2002:a05:600c:3e12:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bda5f4fe9amr59706175e9.17.1797618359619; 
 Fri, 18 Dec 2026 10:25:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm12004265e9.13.2026.12.18.10.25.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:25:59 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 18:25:58 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45
X-Gerrit-Change-Number: 2095
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2095?usp=email>
X-Gerrit-Commit: c3d6bc2992020ad03052c3402d86dc603cd8f315
X-Gerrit-Comment-Date: Fri, 18 Dec 2026 18:25:58 +0000
In-Reply-To: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
References: <gerrit.1793641772000.Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNjQxNzcyMDAwLkllY2RmOGM3OWIyYTNhYWJmMjY0NzZjN2EzNmM0YjEzMmZjZWY5ZTQ1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a36a6dadf6870e10f7f90b533265b9114ade7024-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xecec-000000003Se-1M8Y
Subject: [Openvpn-devel] [S] Change in openvpn[master]: init: simplify
 management_callback_send_cc_message()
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
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1942195524250021452=="
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1942195524250021452==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="+dHsYxctJJQ="; charset=UTF-8

--+dHsYxctJJQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Gert Doering has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail )

Change=
 subject: init: simplify management_callback_send_cc_message()
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Code-Review=
+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iecdf8c79b2a3aa=
bf26476c7a36c4b132fcef9e45
Gerrit-Change-Number: 2095
Gerrit-PatchSet: 4
Ge=
rrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Commen=
t-Date: Fri, 18 Dec 2026 18:25:58 +0000
Gerrit-HasComments: No
Gerrit-Has-L=
abels: Yes

--+dHsYxctJJQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Gert Do=
ering has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p>P=
atch set 4:<span style=3D"border-radius: 3px; display: inline-block; margin=
: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></p>=
<p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=3Demail">=
View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2095?usp=
=3Demail">change 2095</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2095?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Iecdf8c79b2a3aabf26476c7a36c4b132fcef9e45 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2095 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;raz=
vanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Fri, 18 Dec 2026 18:25:58 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--+dHsYxctJJQ=--


--===============1942195524250021452==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1942195524250021452==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1942195524250021452==--

