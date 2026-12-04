Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FDD606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=icLXg+zx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=iTUREnVk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NjLvH3PU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=X+hJxR0u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pf82kb1mfO8q5Rv5nclrZAAcpi5nxs7TuIMi4exd72A=; b=icLXg+zxeGGKASWj6flhuF6Za1
	mzyV/Dza3GVTqla3VIbAsh5Hx0tzDQ0z9DmUmHZy0F57Obnv4/k7txq43NtLDerWbwOwaIejcrlgd
	20fR+rk+Rzrhn9SFEaFF8cARDctPpq2t0S+2plTwLLT2yjbJObfB7Jz1Xzj6t+4AdVp0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZUNt-000000003Dp-49Hn;
	Fri, 04 Dec 2026 14:35:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZUNZ-000000003Cf-2geR
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:35:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NMJYNLSNXJ/oT6xa0UA9rVckmw0UM0yibPDNi87FFKQ=; b=iTUREnVk4yikG+sPjNnnLPB/9N
 eGC/SqukeLoe9/2g0Vfy1Nzx1IahFrGMBxcdvubcRpUuXRCv/rXrTdTLftTUK6XTVYltfQuDxbT/W
 OA+Dg3FXOEbvwF3m/F5l92cjKBIXi+ObBVvnHWwMe6paUGofFqMK+hyL8lMAqV+CfV3g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NMJYNLSNXJ/oT6xa0UA9rVckmw0UM0yibPDNi87FFKQ=; b=NjLvH3PUIzFrcrVHGMiI6R5fJu
 y0KqYWwX6RpUxnrIXrVGbLsSiiKzBdIL6d0kooj5rIusKap1aqqLaVAq50zSZTYl9cJGHLqCU6SX0
 dSU09eS68yw3gySLrLkMJT8RfmYT1zM9AcmtwWx1P8dkcGFTx3ki7iL+ZZ4CZqBpnj6U=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZUNY-000000002l4-0DFe for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:35:17 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so8617965e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 06:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796394909; x=1796999709; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NMJYNLSNXJ/oT6xa0UA9rVckmw0UM0yibPDNi87FFKQ=;
 b=X+hJxR0uMXVsTDgli/PO8QpMrS2bQlZFBoL/Dg/ik7ekU0FhCdHpT8C2PwFm0m7JIE
 r1vwJnLVeb0NGRzLeIAQW6t31nimC7blm6aPw6l7b2xVH/SS2fw+4iGyWRleYKEJTfIz
 FNwS4tBI5hdt7oQwsaMGop0S7Th3v/ldiI+qQs1GTRumzUavgyYls1RD9Fx5jk8pt4wO
 zF0bJb+6YxIUOd3I2fzqag0Yx59yhKYX6+72rqdz1814xghmwSyrrhZXu9N2XwTxIiOy
 QWEfmoE3HuXYad7EtGkeBqqeuMKf1ReHNINsBFhSugyMzg6yKUgf7r633BcXn7dwzMK/
 kgtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394909; x=1796999709;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NMJYNLSNXJ/oT6xa0UA9rVckmw0UM0yibPDNi87FFKQ=;
 b=UIiqDnLQhvQm3gdvL6iNsm0uM5fiCLqG3iIHvo4i8e/Z3XCEtd02CsPgJGgDaxiGKe
 8ajjG1xdMtlJFqTlZyFWFew7gRD7atUrmxYyLjLNp36F16GDtGDsj/rj14t6mjP/AesY
 349NmHBcQD+J6dgLKdXvT6XTrOsUOkk53IUWf/I6mV7MXy5Xz433Am/IrJXrvBkP8F7+
 SV9hAAlVDW18HfZBY1GnkpnvUIHZziIK+5KAhjZCk62V4PRvRg8M4SFDOxGXx00W52PI
 ta5nhYeIFsEUXAHOQlvOG+sa0CiPhFeTdU0jrcV6ksMjmYO36gUM8/2NjVOM8IEHgq9W
 87Iw==
X-Forwarded-Encrypted: i=1;
 AL+hErHjuG15NFmokD79D9kmy0oYQvZlhn7N3va+Y9siKf+np1GRropYgXq8v/fSCVzO/MdlOXX4oe4L0GFvvgWz@lists.sourceforge.net
X-Gm-Message-State: APuU4Z++JQ9s+K3sOAcSYKILtcSXHXSTcfETT1nlOHJDq0q9cWYYi+22
 6b2XmFUPEK9zO2MLm6Sb415wbWLCxqoH6qja0vSC4fZq91pc8nKkF3/SqlQt3FqyQWxiG16GTM8
 bdewH/K6PJmk8NgPhserMZ+2/uX0qoCLznMHQfOOIG9jPAujQPCYqTPJxfjVs4JjlN3xF
X-Gm-Gg: AZFdTZeiBnvA/lYCWHVt1YZXJsq/DT0fG8dXrW6bCdBnlCQyzYla1daR3mP6mZ1rN3b
 NX8o8aqeiN/6q6fD4lt4UXMKW1o6MOa5Ek9kSkL5cT4Prj3td6hkXA4s13B9EWgPXXNNYw3viZ7
 57OmQEvLRrna4id3oWHTs7g7OA+jv0zWLgcV9jf5BxN5xKFisZj/kesbkqcd8sJidHCxa+9cMJq
 OBnu3MBDNV9fz0bl6XTszc/j/Id6tzV/RVfSzyxFo9V+tmhM0aPG9Hnfm6OSvM4aiPCpq2IEWaA
 z5Ept/mFU5hMkRfteFLP/K3aoec5G7sFYiVY6Iv/EGIMDbBibodEeKjwwY6TzbqRRSH4p7E5wnp
 yHaSEc9Sivl4JkXonZ782T/QS7w2qzx837chw/XcM8U1pYcIQM+a13FDCjIC176xWKVZ7W0pc5F
 EXhEX3EJBBpFOzaoqpRLm4CDKC08vZ27NYEVEFXhiLDlBEXvPZQa83o8e6+ttUzIXXONbfAdduN
 IdVNt/8Gd3wNWB9BLtKfDTYH72U1fjCwI8k3/RMUZ15ZzN0bCrEpS853PXaGN/zqyYhNbsNNhwK
 o/AXu8uw7BRz/bekWIJBibIquR9TkabzPKsQ2CMio0YhAQRdKCPSeS7mQMb79Tlu7G9imM5KyUC
 88qoKh+tCJ8efbgQmiYDFJt1bBqk2IypdQGy/kU13d4wCQv+2yrkI9fOR9rkdMQtQao9nj2nhh/
 fUXcmIzHlKBZUiwA==
X-Received: by 2002:a05:600c:8b4c:b0:4a1:df52:3e36 with SMTP id
 5b1f17b1804b1-4bbeb8cf4eemr43708115e9.27.1796394909187; 
 Fri, 04 Dec 2026 06:35:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb6ea33bsm31831905e9.4.2026.12.04.06.35.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:35:08 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 14:35:07 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30
X-Gerrit-Change-Number: 1742
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1742?usp=email>
X-Gerrit-Commit: 6680668eed8bfc4689a042fa34a6ab76d7ce27d9
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 14:35:07 +0000
In-Reply-To: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
References: <gerrit.1782719911000.Iafa9efc1c156974ad9f5752e9de810a8c2f68c30@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLklhZmE5ZWZjMWMxNTY5NzRhZDlmNTc1MmU5ZGU4MTBhOGMyZjY4YzMwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <07b30b95a74445e134e6a6d3a67f0ca7946fc8f5-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZUNY-000000002l4-0DFe
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add probe
 request lookup and the probe-reply decision
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, frank@lichtenheld.com,
 steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7141610623495239249=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7141610623495239249==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2i1DYE6YqxQ="; charset=UTF-8

--2i1DYE6YqxQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Frank Lichtenheld, Ralf Lici, R=C4=83=
zvan Cojocaru, Steffan Karger=2E

Lev Stipakov has posted comments on this =
change by Lev Stipakov=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742=
?usp=3Demail )

Change subject: probe: Add probe request lookup and the pro=
be-reply decision
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 30:

(1 comment)

Commit Message:

https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1742/comment/82054d2f_31fe8098?usp=3Demail :
PS28, Line =
26: the window is the caller's too; the server path passes --hand-window=2E=

> Still not sure why that should be mentioned in this commit message=2E [=
=E2=80=A6]
Removed from commit message and also stopped using --hand-window=
=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Iafa9efc1c156=
974ad9f5752e9de810a8c2f68c30
Gerrit-Change-Number: 1742
Gerrit-PatchSet: 30=

Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-Reviewer: Ralf Lici <ralf@mandelbit=2Ecom>
Ger=
rit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer:=
 Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=
=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Frank =
Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Fri, 04 Dec 2026=
 14:35:07 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Re=
ply-To: Lev Stipakov <lstipakov@gmail=2Ecom>
Comment-In-Reply-To: Steffan K=
arger <steffan@karger=2Eme>

--2i1DYE6YqxQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Frank Lichtenheld, Ralf Lici, R=C4=83zvan Cojocaru, S=
teffan Karger=2E </p>
<p>Lev Stipakov has posted comments on this change by=
 Lev Stipakov=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/1742?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-s=
tyle: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Mes=
sage:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0=
; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742/comment/82054d2f_31fe8098?usp=3Dem=
ail">Patch Set #28, Line 26:</a> <code style=3D"font-family:monospace,monos=
pace">the window is the caller&#39;s too; the server path passes --hand-win=
dow=2E</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; margi=
n: 10px 0; padding: 0 10px;">Still not sure why that should be mentioned in=
 this commit message=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">Removed from commit me=
ssage and also stopped using --hand-window=2E</p></li></ul></li></ul><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1742?usp=
=3Demail">change 1742</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1742?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Iafa9efc1c156974ad9f5752e9de810a8c2f68c30 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 1742 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 30 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt;stef=
fan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&g=
t; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 202=
6 14:35:07 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Ye=
s </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div sty=
le=3D"display:none"> Comment-In-Reply-To: Lev Stipakov &lt;lstipakov@gmail=
=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: Steffan=
 Karger &lt;steffan@karger=2Eme&gt; </div>

</body></html>
--2i1DYE6YqxQ=--


--===============7141610623495239249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7141610623495239249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7141610623495239249==--

