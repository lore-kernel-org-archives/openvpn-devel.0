Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465D6606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 13:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UbBHBz0k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R8TXE0Tb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GLsdApjp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YeAX9few
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9OhhVX6P/Gq91ueZPUif2EHVYdlQqe9wQti4jFYVdGw=; b=UbBHBz0kbm4qA30mdFLUHwSMUe
	zHKyjlF9h2WNRWlMx4aL42d+W9VfNl92qtdo/M2wBLr41sYoYFPFCgAcPDCyOM5pHGd+XxgBDTIIU
	WY1/PfxbSI5yoXz2TVffGTacjT8X17O6HxMoUyNI4o1+5+zIxO+2Gd8Jf4dXr3RlVUJs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhRTN-000000008Mt-0eH8;
	Sat, 26 Dec 2026 13:06:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhRTL-000000008Mh-43iG
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:06:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fAyWcZxUXiOnx0vEQ+WRxYVlR106RtzKKZPbx2z3f8A=; b=R8TXE0TbrbqpKLJZB6aiZdnd2L
 H9pKx6Bm72AnlvH5d3W5yBPZsBromVupHhpIDuQFI4X9Tsb/mFRGI7hIQ1G9h37Uii1hsvf0G2Qns
 1Z1gwWjQjIwRtTX41Uuwdo+m1Z1vCBogTTBq6z3nrWmZrtjyb2T1Y/MQUWmLhFvbjrW8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=fAyWcZxUXiOnx0vEQ+WRxYVlR106RtzKKZPbx2z3f8A=; b=GLsdApjpris02O5sjWHxowUD5+
 Drr1VAcDTrNQGTIXbb3+LvzM0Iq7t0XM/ChPqixr6y+wQxLr51wCJY8id8RReONvuTDRlpDaC15T9
 b3pzHQZMXCI48HlrQBDWdsX5qtu1H9B2uKs0jnWl07xl/qk/wnsnfTuJ5NEOoceJHzc4=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhRTK-000000004vI-0Bdy for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 13:06:07 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so27112455e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 05:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798290359; x=1798895159; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fAyWcZxUXiOnx0vEQ+WRxYVlR106RtzKKZPbx2z3f8A=;
 b=YeAX9few6eaz17TWeMq28IsH2MwK8enLm6dD7Gmq7R07K/kId4ZDXUFTXahb14VnFe
 xEtN6zN8mylfgdvBkM3C0pI0Yw/qms6wADs67IuKDpIboxUkJIoXQHkjU0+30IEe0t31
 mLUiAqiLqJkpdw88I90rkwNPD3EBtIEqP2L9WhFwfaFvUIIOLmzlK9iuB3bs1KhaBP2d
 Gt48Ujihy2QjpDtWs7L/oSXjBVCPWRqfTeoISKpWIVKY1mPb3hhvR2KYXOU50ZrWPzg2
 s9z5hRFG7MlO3SZ4hNNGKCe8Uq9P6+XPrpUsDumD5wuhZJJpAcnBtsOwCLfSmBTQeOHL
 PDCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798290359; x=1798895159;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fAyWcZxUXiOnx0vEQ+WRxYVlR106RtzKKZPbx2z3f8A=;
 b=HSK9bFW7LrcyO6TVpeOc6iGHgLUgKcyjlydn03xun4EqsqPFajlAdS2nN7ZhwJnQ54
 wqtupbrcVCsEPAGbi6gNmcnVP1YZ79UMuqIg9lH6qdACikJ94k2Iq+7S/DC/nQCcFXov
 bj7BFLPplpMNBOOiKE5I4V96s7DjowbQ/SOR9Rnnh8dsGINQhDOoCO0gypWGuxNBa7Jl
 pouhkh9bo8HH9wxHvtou9ZH1ZtfjYS9xf2iFLbyke6MD2/jXJPxbQAEWQ3PH5x4CExIg
 fGpLBvjl0Cz73DmYFly3ZESvFVYUm5luxsIZXBnZDq87yfrqgVL7xWcgE5MtgOYaEAs0
 8Azw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/qb3h/gb2Najvkq5ewMyklZFEfQZvNuz5SpOvDDBsLkK03RlCbonV/58NvwoKO3YvgdoPpMxjk7QUbki3@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHmP9TK73t5fpYb3NjHZkWbvt7qHU2g6aITNzOpaKEIW2skGUqx
 0igs+3fnu4pQU9SCq9x4EUplF+LN2ipTQO3KAtCv053mPgg20rIjyJeIuT+Ua41VZIg8sdhlaEj
 80JWTYo0jj0lyhAZkRvXA+110so8/LeBg0nACrmoILost9qAWkNX4kl14fOhdu6xwSt2yIiD38G
 JJllv9ZQ==
X-Gm-Gg: AZFdTZfyjij/FK86qheO6dzLJJt0ACIKwTZZ9Mmg9pUCn15Y2Y9JbRR6RPfK0eTGnh1
 rF3z0dfPE3ua5D+5Pf5qzIKZwFXhOo86fIbVAjahz4oaDxrHKPPIN3Q5Cz+FwM2biHQwWLnuM/x
 V5azzsqhFb/cTipChAX98zm5e9rjtVTWxbn6l0C+8aIBrJjiiV0PWSxEYX2CWEKrYnPtkxhpSHe
 x+uNhaLZXvyJlonsTFF4s77H9oGRQ6mPZFSQ/cDiQfPilSizreRYD4pmricsdV0hU1+1PRDD6RR
 07IpagBscRs/fPQpUEDO/JNF8TPA4zZgCELXGOd2V2tCecDPW+VEPG8XNeT2e/gHe6bwJGe119d
 gFKn0X3k3njLSgtIRJsV26Bo02UdZct3zFltS2dS1Xfnd7e5zJODDS8IejgJwj28lVi72QTBbuf
 brMEVVUnWmgMPy8YmWpK4sRUymKsD6UMDFPI4kOyJlK2xtb5eym1i+VTTLo4ElOaIHJXEceSDlx
 lhc3cDnmoiorJzGvWeKWQOpmLRGWm+M2wJ8CPohBAgH2LrIxTq2OhJqkETAOGDjk+u2SFwWP7ED
 36tpjv2QZRToE49ADnUbU/U9Rm9gwchQWN48J3T8v4GptwlDp4eY+phXMu6jJFKAGdNxvEK+/xX
 MWBMxskXL+czgEA52eIb2+cmfJ0gximKbn3aM/Q2BJ5brxBoUwdMMdxicenJx1A0xOjIeSEB122
 1mARzKm3zJmF7a0OrlwdvwVWVNxisa51Ljf3kD9Q==
X-Received: by 2002:a05:600c:c8f:b0:4bd:c862:b810 with SMTP id
 5b1f17b1804b1-4bdcf8a0abbmr233308935e9.13.1798290359293; 
 Sat, 26 Dec 2026 05:05:59 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm301488905e9.0.2026.12.26.05.05.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 05:05:58 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 13:05:58 +0000
To: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava?= <camilomendoza.dev@outlook.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b
X-Gerrit-Change-Number: 2494
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2494?usp=email>
X-Gerrit-Commit: e19bacaeb0cc96c13c2834cbffd5ecfc8001a374
X-Gerrit-Comment-Date: Sat, 26 Dec 2026 13:05:58 +0000
In-Reply-To: <gerrit.1798288149000.I81a38a85f558485c70efd80ccd0cfa2ebe3f249b@gerrit.openvpn.net>
References: <gerrit.1798288149000.I81a38a85f558485c70efd80ccd0cfa2ebe3f249b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQ5MDAwLkk4MWEzOGE4NWY1NTg0ODVjNzBlZmQ4MGNjZDBjZmEyZWJlM2YyNDliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b4d6d5b90d34b7fc781ecdae064dfe5b38a9f6a7-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhRTK-000000004vI-0Bdy
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options: check that
 pkcs11-private-mode is parsed correctly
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
 camilomendoza.dev@outlook.com, openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6489099315841820282=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6489099315841820282==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6i8g7xYCVDc="; charset=UTF-8

--6i8g7xYCVDc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Camilo Andr=C3=A9s Mendoza Pava=2E

G=
ert Doering has posted comments on this change by Camilo Andr=C3=A9s Mendoz=
a Pava=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=3Demail )

=
Change subject: options: check that pkcs11-private-mode is parsed correctly=

=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 1: Code-Review-1

(1 comment)

Patchset:

PS1: 
A single line mentioning C=
laude is sufficient=2E  3 lines, one of them pointing to a URL nobody can l=
ook at, is too much=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2494?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b
Gerrit-Change-Number: 2494
=
Gerrit-PatchSet: 1
Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava <camilomen=
doza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC=
: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention:=
 Camilo Andr=C3=A9s Mendoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit=
-Comment-Date: Sat, 26 Dec 2026 13:05:58 +0000
Gerrit-HasComments: Yes
Gerr=
it-Has-Labels: Yes

--6i8g7xYCVDc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Camilo Andr=C3=A9s Mendoza Pava=2E </p>
<p>Gert Doeri=
ng has posted comments on this change by Camilo Andr=C3=A9s Mendoza Pava=2E=
</p><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block=
; margin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</s=
pan></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2494?usp=
=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-style: none=
; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Patchset:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2494?tab=3Dcomments&amp;usp=3Demail">Patch Set #1:</a> =
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">A single line mentioning Claude is sufficient=2E  3 lines, one of them=
 pointing to a URL nobody can look at, is too much=2E</p></li></ul></li></u=
l><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
494?usp=3Demail">change 2494</a>=2E To unsubscribe, or for help writing mai=
l filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Ema=
ilMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eo=
rg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2494?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Ch=
ange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comme=
nt </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: I81a38a85f558485c70efd80ccd0cfa2ebe3f249b </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 2494 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerr=
it-Owner: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=
=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esou=
rceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ca=
milo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 26 Dec 2026 13:0=
5:58 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </di=
v>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></htm=
l>
--6i8g7xYCVDc=--


--===============6489099315841820282==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6489099315841820282==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6489099315841820282==--

