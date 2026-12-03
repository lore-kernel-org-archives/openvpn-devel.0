Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E49C606A322
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=d7iafkth;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HRuOmvq0;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MLfP83lv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dw5Gukc0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ohkvzmB2O4xJs6r/yu+tdjRv5HOojheE4K7CPElND40=; b=d7iafkth8aeXMIAVpknMknH4x6
	La9vPGDnooax2L6X6x2KEgsvRJ088SaaZIS6wWvOF2EPxbzdxd54d+jmjSkU/WRSeiW/PCfBNiuVH
	OJ7zqTB3Y4/Z8N+AWu81eAR8WvEVRgi630sja8UK94jvKhkBFcz/wD9Q8Bvh2A8E3lB8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ6oR-000000005pj-1PDl;
	Thu, 03 Dec 2026 13:25:27 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ6oQ-000000005pd-0woR
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:25:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FVACCjhNAJF5ZDdDc6sE+h8+sZ7xgHDDnEONQK3zfjc=; b=HRuOmvq0AGA2dNG4e0R2d9ELzK
 eXk3mKULFFgHEE8Tcv+NKHPfgSdDoFLTjUjLRjrMpwY85Os1S8j9C44x2RIjgOj32fYJTUDmY6qUb
 8Kr/xBMy/KmCgna+4rvfN/CEP9BdP1BE3bODHKvvQ+UBEjV8UnUUHBED5ckUIW3ZgTK8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FVACCjhNAJF5ZDdDc6sE+h8+sZ7xgHDDnEONQK3zfjc=; b=MLfP83lvG0z5o5QnoxKLWpB0yi
 j6UV1Ue58e7Dn2xFlAKKhgnUjuuBWelINwIwl6cv3r9Y5QnewdiFnjVcItH0CUWQCQbEOhgy4ZHsr
 Y/7YL2c+UxbzHvjcZ59PbeVshz1yrCffV3v9lOYY6Bf6oXq5zQBwNhKf6L87kjMYdprk=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ6oP-000000007ZD-0r18 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 13:25:26 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so10899325f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 05:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796304318; x=1796909118; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FVACCjhNAJF5ZDdDc6sE+h8+sZ7xgHDDnEONQK3zfjc=;
 b=dw5Gukc0qb/BKZg/+OdsZMvGt5MmoextnOWcQOEo+DBBWxL5knv1xizFBtV66f1tT0
 8Ryb6yRtFoa5ZvC26Lh8wmYEFwB/7Wl8VHRzO3yLx/V7AyoIbnHLBJ8fzXKtGolFxoiF
 BlgM4Yq21sDRIg3dOzXRXqE/nvOIsNQVDg74l3Ftawze9CVEtOf0LHCCv0eLi7pXU7we
 9PJFqo0WTsXg464ppCTFYEzzVmHRjDy9r8j2vfzhP2sdspw43Nb1fA4jAZj0uh5AG88L
 DJ9MhXrMyXVSLtWEXJac+LCIqxGj90IyDlIPuJUFHIhC4FonjPQLuCtZzgZ2XLe5bAI/
 l54g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796304318; x=1796909118;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FVACCjhNAJF5ZDdDc6sE+h8+sZ7xgHDDnEONQK3zfjc=;
 b=0P68YW2BazHWWskzsu60caOuHgTLRsrVdCB9ZeFd3T/DFcI1TGumyXC1Q4/iF6E49X
 +mKpIaqFioQR8xxzvAQOgR6fiOAtDplREdm0D68x1J7WzJKKXpcqEQQAwVwz9t4sxzEf
 031qZX2Mrvm8EEKsnQMSD/UZWMKITRcTOsYccAH99fFLUF1Qedfv2Inp4Mx7cldTL7DM
 YxPoqNQkxAX+87iVUDRorJh5VMzg1VpZewk7aJAZ0Mf9rxvXM0GH9vE3DG6LqN6qCW0u
 zA9EqndeE8DQZ64NnwS1+Xe6LLm/3o432OKeJvNm2ra0dO2EX5vBcYSsGxLMyQLb7Iik
 zjWw==
X-Forwarded-Encrypted: i=1;
 AL+hErHRShgjg0x30r1GBVK1rrIFlKTwb84O7AAyvt08uOtx9SczAhqV9MP0lLP8ezy1JpVE6ehioDeS9k6vaO0M@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8y6uavbRBdvwX+p7Zr4hElf661k3EETsK9PPuL0Wx+QTOC+tFv
 Ysx0TuTap/XuABrMMVM0jYNJQZCHfQuhQf+icjn55175BfXIa7rroCLzbb1oJeD2ULc/0Bnn4Ps
 +L0AJI0gxbE6sr/QjE9x8ybd+boozmHGoXRe5MHsiURpIGYzUpkfPXJZLRR8QOgWkqMVqFsljMd
 e+mX8Czw==
X-Gm-Gg: AZFdTZemtRuETxh+luorvoRy5IU/MTw+KP4l0XiWFs9HBD1nnjmQo76u9Rcy9rDbTOW
 ibSxomZgW6oP54v1GB9S7hxwiEc77aIo5Mfi8vna2fGy1L7+TeEoO3YU259gqLDTw+6kTXJit7i
 VQlQ08RFlk3LnFkCNKjGGhn8vm5fcyPbho9xwpnCFbuoJneNPHkLcz8VosvdwEKmrqrX9n0T5HE
 CC6KPwggLhqiwe1tNauF3ZlR5IuabbqX/sgMM6U7X/NGq50ftyrYJwftsOaj8CyD7jye4PpQkFe
 vRkun6lachSkNWKFwYJ6aDo1kWLsglXX5Y0hzK1kYU3WNGxkZ2qa+34byuekta2eBpguBawZmn8
 qqYOGrs48ZLZvSmEQU1bv/iQ8ABj5bH0O4OSEB1Sv+QcPyaNqyuFapI54OFNOyDhM9qvyZJH80F
 hI8NvzvYhdzFj6/RADovh+iUk7JhUrZqWoB3fzaK4Er27PrIrkO2oNX/gmVw2OeRm4exDp64t/D
 CmOQHRTyuXD/wvbvGwfDwxgRKKke43/RR8Tbw0oEOqjaBqyz7PZ/jubUYR+xyzuAePsvLlmtQhY
 teWhoMHbjHxj755+gDQQjWuD58ObSEHZijoF+lzBUqg5CXJWqb6Ponh24IH2iTzAM80VX1cyXqE
 0Vd2Fi0X51kYjOxf/dKd8igMg9u7N7y+W3RQi6mccocZiWdwIe9SkxK/15oDv3SiLzNUIZVxCgh
 w5DC+4bnhWa/8Jig==
X-Received: by 2002:a05:6000:454f:b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4abb225e981mr59533105f8f.25.1796304318308; 
 Thu, 03 Dec 2026 05:25:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm84209674f8f.44.2026.12.03.05.25.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:25:17 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 13:25:16 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 8
X-Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4
X-Gerrit-Change-Number: 2037
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2037?usp=email>
X-Gerrit-Commit: 9aa7ba239411754b2fee8c60271aadcafef95d42
X-Gerrit-Comment-Date: Thu, 3 Dec 2026 13:25:16 +0000
In-Reply-To: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
References: <gerrit.1793043747000.I695967524bb9e83887b8c07d0d09baff6e41acf4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzMDQzNzQ3MDAwLkk2OTU5Njc1MjRiYjllODM4ODdiOGMwN2QwZDA5YmFmZjZlNDFhY2Y0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <55d094d996ec02b0f0f981d51ed0131517cd7284-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZ6oP-000000007ZD-0r18
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Add python scripts
 that demonstrate the ACC protocol
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7529139094624828007=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7529139094624828007==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dxryhtYlhP8="; charset=UTF-8

--dxryhtYlhP8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Mateusz Mazurek, Ralf Lici=2E

Arne S=
chwabe has posted comments on this change by Arne Schwabe=2E ( https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail )

Change subject: Add pyth=
on scripts that demonstrate the ACC protocol
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 8:

(1 comment)

File sample/man=
agement/acc_sysinfo_client_demo=2Epy:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2037/comment/64a1c317_87806307?usp=3Demail :
PS8, Line 133:         =
except asyncio=2ETimeoutError, OSError:
> Hmm, this syntax (multiple except=
ions without parentheses) is only valid in Python 3=2E14+=2E [=E2=80=A6]
Ac=
knowledged



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2037?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69596=
7524bb9e83887b8c07d0d09baff6e41acf4
Gerrit-Change-Number: 2037
Gerrit-Patch=
Set: 8
Gerrit-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: M=
ateusz Mazurek
Gerrit-CC: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Mateus=
z Mazurek
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Comment=
-Date: Thu, 03 Dec 2026 13:25:16 +0000
Gerrit-HasComments: Yes
Gerrit-Has-L=
abels: No
Comment-In-Reply-To: Mateusz Mazurek

--dxryhtYlhP8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Mateusz Mazurek, Ralf Lici=2E </p>
<p>Arne Schwabe ha=
s posted comments on this change by Arne Schwabe=2E</p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2037?usp=3Demail">View Change</a></p><=
p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"ma=
rgin: 0; padding: 0;"><p>File sample/management/acc_sysinfo_client_demo=2Ep=
y:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; p=
adding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2037/comment/64a1c317_87806307?usp=3Demail=
">Patch Set #8, Line 133:</a> <code style=3D"font-family:monospace,monospac=
e">        except asyncio=2ETimeoutError, OSError:</code></p><p><blockquote=
 style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Hm=
m, this syntax (multiple exceptions without parentheses) is only valid in P=
ython 3=2E14+=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">Acknowledged</p></li></ul></l=
i></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2037?usp=3Demail">change 2037</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2037?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I695967524bb9e83887b8c07d0d09baff6e41acf4 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2037 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 8 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-CC: Mateusz Mazurek </div>
<div style=3D"dis=
play:none"> Gerrit-CC: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Es=
ourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Mateusz Mazurek </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf =
Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerri=
t-Comment-Date: Thu, 03 Dec 2026 13:25:16 +0000 </div>
<div style=3D"displa=
y:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit=
-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Ma=
teusz Mazurek </div>

</body></html>
--dxryhtYlhP8=--


--===============7529139094624828007==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7529139094624828007==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7529139094624828007==--

